part of '../action.dart';

class _DelayTestTarget {
  const _DelayTestTarget({
    required this.proxyName,
    required this.testUrl,
    required this.key,
  });

  final String proxyName;
  final String testUrl;
  final String key;
}

typedef _DelayTestBatch = ({List<Proxy> proxies, String? testUrl});

class _DelayTestJob {
  _DelayTestJob(Iterable<String> keys) : held = keys.toSet();

  final Set<String> held;
  final Set<String> startedOnDispatch = {};
  bool cancelled = false;
}

class _SpeedTestJob {
  _SpeedTestJob(this.proxyName, this.previous);

  final String proxyName;
  final SpeedTestState? previous;
  bool cancelled = false;

  void Function()? abort;
}

@Riverpod(keepAlive: true)
class ProxiesAction extends _$ProxiesAction {
  CoreController get _core => ref.read(coreHandlerProvider);

  final TaskPool _delayTestPool = TaskPool(maxConcurrentDelayTests);

  final List<_DelayTestJob> _delayTestJobs = [];

  final List<Delay> _bufferedDelays = [];

  final List<String> _bufferedStarts = [];

  final List<String> _bufferedFinishes = [];

  Timer? _delayFlushTimer;

  final Map<String, String> _pendingSelectedRollback = {};

  _SpeedTestJob? _speedTestJob;

  @override
  void build() {
    ref.onDispose(() => _delayFlushTimer?.cancel());
    ref.listen(coreStatusProvider, (_, next) {
      if (next != CoreStatus.connected) {
        cancelDelayTests();
        cancelSpeedTest();
      }
    });
  }

  void cancelDelayTests() {
    for (final job in _delayTestJobs) {
      job.cancelled = true;
      job.held.clear();
    }
    _delayFlushTimer?.cancel();
    _delayFlushTimer = null;
    _bufferedDelays.clear();
    _bufferedStarts.clear();
    _bufferedFinishes.clear();
    ref.read(pendingDelayTestsProvider.notifier).clear();
  }

  void _scheduleDelayFlush() {
    _delayFlushTimer ??= Timer(renderThrottleDuration, _flushDelayResults);
  }

  void _flushDelayResults() {
    _delayFlushTimer?.cancel();
    _delayFlushTimer = null;
    if (_bufferedDelays.isNotEmpty) {
      final delays = List.of(_bufferedDelays);
      _bufferedDelays.clear();
      ref.read(delayDataSourceProvider.notifier).setDelays(delays);
    }
    if (_bufferedStarts.isNotEmpty || _bufferedFinishes.isNotEmpty) {
      final started = List.of(_bufferedStarts);
      final finished = List.of(_bufferedFinishes);
      _bufferedStarts.clear();
      _bufferedFinishes.clear();
      ref
          .read(pendingDelayTestsProvider.notifier)
          .apply(started: started, finished: finished);
    }
  }

  void updateGroupsDebounce([Duration? duration]) {
    debouncer.call(FunctionTag.updateGroups, updateGroups, duration: duration);
  }

  void changeProxyDebounce(String groupName, String proxyName) {
    _pendingSelectedRollback.putIfAbsent(
      groupName,
      () => _currentSelectedName(groupName),
    );
    // Unpinning a computed group reads as an empty pick; on the panel
    // that is the auto child, and the selection must move on the tap,
    // not after the debounce lands the PUT.
    if (bearingSingBoxApi(ref) != null) {
      if (proxyName.isEmpty) {
        final panel = ref.read(singBoxPanelGroupsProvider).value;
        proxyName = panel == null
            ? proxyName
            : singBoxPanelAutoChild(panel, groupName) ?? proxyName;
      }
      if (proxyName.isNotEmpty) {
        ref
            .read(singBoxPanelPickOverridesProvider.notifier)
            .apply(groupName, proxyName);
      }
    }
    ref
        .read(profilesActionProvider.notifier)
        .updateCurrentSelectedMap(groupName, proxyName);
    debouncer.call((FunctionTag.changeProxy, groupName), (
      String groupName,
      String proxyName,
    ) async {
      await changeProxy(groupName: groupName, proxyName: proxyName);
      updateGroupsDebounce();
    }, args: [groupName, proxyName]);
  }

  String _currentSelectedName(String groupName) {
    return ref.read(currentProfileProvider)?.selectedMap[groupName] ?? '';
  }

  Future<void> updateGroups() async {
    try {
      ref.read(groupsProvider.notifier).value = await retry(
        task: () async {
          final sortType = ref.read(
            proxiesStyleSettingProvider.select((state) => state.sortType),
          );
          final delayMap = ref.read(delayDataSourceProvider);
          final testUrl = ref.read(
            appSettingProvider.select((state) => state.testUrl),
          );
          final selectedMap = ref.read(
            currentProfileProvider.select((state) => state?.selectedMap ?? {}),
          );
          try {
            return await _core.getProxiesGroups(
              selectedMap: selectedMap,
              sortType: sortType,
              delayMap: delayMap,
              defaultTestUrl: testUrl,
            );
          } catch (e) {
            commonPrint.log(
              'updateGroups error: $e',
              logLevel: coreFailureLogLevel(e),
            );
            return [];
          }
        },
        retryIf: (res) => res.isEmpty,
      );
      ref.invalidate(singBoxPanelGroupsProvider);
    } catch (e) {
      // The Core failure path already runs inside the retry task above; a
      // throw here only means ref.read hit a disposed container or the
      // groupsProvider write itself failed.
      commonPrint.log(
        'updateGroups failed: $e',
        logLevel: coreFailureLogLevel(e),
      );
    }
  }

  void updateCurrentGroupName(String groupName) {
    final profile = ref.read(currentProfileProvider);
    if (profile == null || profile.currentGroupName == groupName) return;
    ref
        .read(profilesProvider.notifier)
        .put(profile.copyWith(currentGroupName: groupName));
  }

  void updateCurrentUnfoldSet(Set<String> value) {
    final currentProfile = ref.read(currentProfileProvider);
    if (currentProfile == null) return;
    ref
        .read(profilesProvider.notifier)
        .put(currentProfile.copyWith(unfoldSet: value));
  }

  void setDelay(Delay delay) {
    ref.read(delaySamplesProvider.notifier).record(delay);
    _bufferedDelays.add(delay);
    _scheduleDelayFlush();
  }

  Future<void> changeProxy({
    required String groupName,
    required String proxyName,
  }) async {
    final profilesAction = ref.read(profilesActionProvider.notifier);
    final rollbackName =
        _pendingSelectedRollback.remove(groupName) ??
        _currentSelectedName(groupName);
    profilesAction.updateCurrentSelectedMap(groupName, proxyName);
    final ChangeProxyResult result;
    var panelPick = false;
    try {
      final api = bearingSingBoxApi(ref);
      if (api != null) {
        panelPick = true;
        ref
            .read(singBoxPanelPickOverridesProvider.notifier)
            .apply(groupName, proxyName);
        // The panel spells the built-in leaves lowercase.
        final panelTable = ref.exists(singBoxPanelGroupsProvider)
            ? ref.read(singBoxPanelGroupsProvider).value
            : null;
        final members = panelTable?[groupName]?.all;
        final panelName = switch (proxyName) {
          'DIRECT' when members?.contains('direct') ?? false => 'direct',
          'REJECT' when members?.contains('block') ?? false => 'block',
          _ => proxyName,
        };
        await api.changeProxy(groupName, panelName);
        ref.invalidate(singBoxPanelGroupsProvider);
        result = const ChangeProxyResult(changed: true);
      } else {
        result = await _core.changeProxy(
          ChangeProxyParams(groupName: groupName, proxyName: proxyName),
        );
        if (result.message.isNotEmpty) {
          throw MessageException(result.message);
        }
      }
    } catch (error) {
      commonPrint.log(
        'changeProxy($groupName -> $proxyName) failed: $error',
        logLevel: coreFailureLogLevel(error),
      );
      if (panelPick) {
        ref.read(singBoxPanelPickOverridesProvider.notifier).clear(groupName);
      }
      profilesAction.updateCurrentSelectedMap(groupName, rollbackName);
      dialogs.showNotifier(
        currentAppLocalizations.changeProxyFailedTip,
        level: MessageLevel.error,
      );
      return;
    }
    if (!result.changed) {
      return;
    }
    try {
      final api = bearingSingBoxApi(ref);
      if (api != null) {
        // The panel offers no tracker reset, only dropping connections.
        if (ref.read(appSettingProvider).closeConnections) {
          await api.closeConnections();
        }
      } else if (ref.read(appSettingProvider).closeConnections) {
        await _core.closeConnections();
      } else {
        await _core.resetConnections();
      }
    } catch (error) {
      commonPrint.log(
        'changeProxy($groupName -> $proxyName) connection reset failed: $error',
        logLevel: coreFailureLogLevel(error),
      );
    }
  }

  Future<String> updateProvider(
    ExternalProvider provider, {
    bool showLoading = false,
  }) async {
    final operation = showLoading
        ? ref
              .read(updatingKeysProvider.notifier)
              .start(provider.updatingKey, scope: UpdatingScope.core)
        : null;
    try {
      final clashProvidersAction = ref.read(
        clashProvidersActionProvider.notifier,
      );
      final ruleSet = await clashProvidersAction.remoteProviderOf(provider);
      if (ruleSet != null) {
        await clashProvidersAction.syncRemote(ruleSet);
      }
      final message = await _core.updateExternalProvider(
        providerName: provider.name,
      );
      if (message.isNotEmpty) return message;
      ref
          .read(providersProvider.notifier)
          .setProvider(await _core.getExternalProvider(provider.name));
      return '';
    } finally {
      if (operation != null) {
        ref
            .read(updatingKeysProvider.notifier)
            .stop(provider.updatingKey, operation);
      }
    }
  }

  Future<String> sideLoadExternalProvider(
    ExternalProvider provider,
    String data, {
    bool showLoading = false,
  }) async {
    final operation = showLoading
        ? ref
              .read(updatingKeysProvider.notifier)
              .start(provider.updatingKey, scope: UpdatingScope.core)
        : null;
    try {
      final message = await _core.sideLoadExternalProvider(
        providerName: provider.name,
        data: data,
      );
      if (message.isNotEmpty) return message;
      ref
          .read(providersProvider.notifier)
          .setProvider(await _core.getExternalProvider(provider.name));
      return '';
    } finally {
      if (operation != null) {
        ref
            .read(updatingKeysProvider.notifier)
            .stop(provider.updatingKey, operation);
      }
    }
  }

  Future<void> proxyDelayTest(Proxy proxy, [String? testUrl]) {
    return _runDelayTests([
      (proxies: [proxy], testUrl: testUrl),
    ]);
  }

  /// Measures the node [proxy] resolves to; one test at a time, as a test saturates the link it measures.
  Future<void> proxySpeedTest(Proxy proxy) async {
    if (_speedTestJob != null) {
      return;
    }
    final singBoxBearing = bearingSingBoxApi(ref) != null;
    if (singBoxBearing && !ref.read(speedTestSingBoxSupportedProvider)) {
      return;
    }
    final target = computeRealSelectedProxyState(
      proxy.name,
      groups: ref.read(groupsProvider),
      selectedMap: ref.read(
        currentProfileProvider.select((state) => state?.selectedMap ?? {}),
      ),
    ).proxyName;
    if (target.isEmpty) {
      return;
    }
    final store = ref.read(speedTestResultsProvider.notifier);
    final job = _SpeedTestJob(
      target,
      ref.read(speedTestResultsProvider)[target],
    );
    _speedTestJob = job;
    store.set(target, const SpeedTestState.running());
    try {
      final result = singBoxBearing
          ? await _singBoxSpeedTest(target, job)
          : await _core.testSpeed(target);
      if (job.cancelled) {
        return;
      }
      if (result != null && result.succeeded) {
        store.set(
          target,
          SpeedTestState.succeeded(
            mbps: result.mbps!,
            totalBytes: result.totalBytes,
          ),
        );
      } else {
        final error = result?.error ?? '';
        if (error.isNotEmpty) {
          commonPrint.log('Speed test failed for $target: $error');
        }
        store.set(
          target,
          SpeedTestState.failed(error: error.isEmpty ? null : error),
        );
      }
    } catch (error) {
      commonPrint.log(
        'Speed test failed for $target: $error',
        logLevel: coreFailureLogLevel(error),
      );
      if (!job.cancelled) {
        store.set(target, SpeedTestState.failed(error: '$error'));
      }
    } finally {
      if (identical(_speedTestJob, job)) {
        _speedTestJob = null;
      }
    }
  }

  Future<SpeedTestResult?> _singBoxSpeedTest(
    String target,
    _SpeedTestJob job,
  ) async {
    final profile = ref.read(currentProfileProvider);
    if (profile == null) {
      return null;
    }
    final text = await readTextFileTask(
      await appPath.getProfilePath(profile.id.toString()),
    );
    if (text == null || text.isEmpty) {
      return null;
    }
    final tester = ref.read(singBoxSpeedTesterProvider);
    job.abort = tester.cancel;
    return tester.measure(
      targetName: target,
      profileText: text,
      homeDir: await appPath.homeDirPath,
      cancelled: () => job.cancelled,
    );
  }

  void cancelSpeedTest() {
    final job = _speedTestJob;
    if (job == null) {
      return;
    }
    job.cancelled = true;
    _speedTestJob = null;
    job.abort?.call();
    final store = ref.read(speedTestResultsProvider.notifier);
    final previous = job.previous;
    if (previous == null || previous.phase == SpeedTestPhase.running) {
      store.clear(job.proxyName);
    } else {
      store.set(job.proxyName, previous);
    }
  }

  Future<void> delayTest(List<Proxy> proxies, [String? testUrl]) async {
    await _runDelayTests([(proxies: proxies, testUrl: testUrl)]);
    ref.read(sortNumProvider.notifier).add();
  }

  Future<void> delayTestGroups(List<Group> groups) async {
    await _runDelayTests([
      for (final group in groups) (proxies: group.all, testUrl: group.testUrl),
    ]);
    ref.read(sortNumProvider.notifier).add();
  }

  Future<void> delayTestPageGroup(
    String groupName, {
    bool matchSearch = true,
  }) async {
    final group = ref.read(groupsProvider).getGroup(groupName);
    if (group == null) {
      return;
    }
    final testing = ref.read(delayTestingGroupsProvider.notifier);
    if (!testing.start(groupName)) {
      return;
    }
    try {
      final query = SearchQuery(
        matchSearch ? ref.read(queryProvider(QueryTag.proxies)) : '',
      );
      await delayTest(
        group.all.whereMatches(query, (proxy) => proxy.searchFields).toList(),
        group.testUrl,
      );
    } finally {
      testing.stop(groupName);
    }
  }

  List<_DelayTestTarget> _resolveDelayTestTargets(
    List<_DelayTestBatch> batches,
  ) {
    final groups = ref.read(groupsProvider);
    final selectedMap = ref.read(
      currentProfileProvider.select((state) => state?.selectedMap ?? {}),
    );
    final seen = <String>{};
    final targets = <_DelayTestTarget>[];
    for (final batch in batches) {
      final fallbackTestUrl = ref.read(realTestUrlProvider(batch.testUrl));
      for (final proxy in batch.proxies) {
        final state = computeRealSelectedProxyState(
          proxy.name,
          groups: groups,
          selectedMap: selectedMap,
        );
        if (state.proxyName.isEmpty) {
          continue;
        }
        final currentTestUrl = state.testUrl.takeFirstValid([fallbackTestUrl]);
        final key = delayTestKey(currentTestUrl, state.proxyName);
        if (!seen.add(key)) {
          continue;
        }
        targets.add(
          _DelayTestTarget(
            proxyName: state.proxyName,
            testUrl: currentTestUrl,
            key: key,
          ),
        );
      }
    }
    return targets;
  }

  Future<void> _runDelayTests(List<_DelayTestBatch> batches) async {
    final targets = _resolveDelayTestTargets(batches);
    if (targets.isEmpty) {
      return;
    }
    final pending = ref.read(pendingDelayTestsProvider.notifier);
    final job = _DelayTestJob(targets.map((target) => target.key));
    _delayTestJobs.add(job);
    // TaskPool.run starts a task synchronously while it has an idle slot.
    job.startedOnDispatch.addAll(
      targets.take(_delayTestPool.idleSlots).map((target) => target.key),
    );
    pending.apply(acquired: job.held, started: job.startedOnDispatch);
    try {
      await Future.wait(
        targets.map(
          (target) => _delayTestPool.run(() => _runDelayTest(job, target)),
        ),
      );
    } finally {
      _delayTestJobs.remove(job);
      _flushDelayResults();
      final abandoned = job.held.toList();
      job.held.clear();
      pending.apply(
        finished: abandoned.where(job.startedOnDispatch.contains),
        released: abandoned.where(
          (key) => !job.startedOnDispatch.contains(key),
        ),
      );
    }
  }

  Future<void> _runSingBoxDelayTest(
    _DelayTestJob job,
    _DelayTestTarget target,
    SingBoxClashApi api,
  ) async {
    try {
      final value = await api.delay(target.proxyName, target.testUrl);
      if (!job.cancelled) {
        setDelay(
          Delay(name: target.proxyName, url: target.testUrl, value: value),
        );
      }
    } on SocketException {
      // An unanswered panel is a dead bearer, not a slow node.
      job.cancelled = true;
    } catch (_) {
      if (!job.cancelled) {
        setDelay(
          Delay(
            name: target.proxyName,
            url: target.testUrl,
            value: delayTimedOutValue,
          ),
        );
      }
    }
  }

  Future<void> _runDelayTest(_DelayTestJob job, _DelayTestTarget target) async {
    if (job.cancelled) {
      return;
    }
    if (!job.startedOnDispatch.contains(target.key)) {
      _bufferedStarts.add(target.key);
      _scheduleDelayFlush();
    }
    try {
      final api = bearingSingBoxApi(ref);
      if (api != null) {
        await _runSingBoxDelayTest(job, target, api);
      } else {
        final delay = await _core.getDelay(target.testUrl, target.proxyName);
        if (delay != null && !job.cancelled) {
          setDelay(delay);
        }
      }
    } catch (error) {
      if (error is CoreMethodException && error.isCoreUnavailable) {
        job.cancelled = true;
      }
      commonPrint.log(
        'Delay test failed for ${target.proxyName}: $error',
        logLevel: coreFailureLogLevel(error),
      );
    } finally {
      if (job.held.remove(target.key)) {
        _bufferedFinishes.add(target.key);
        _scheduleDelayFlush();
      }
    }
  }
}
