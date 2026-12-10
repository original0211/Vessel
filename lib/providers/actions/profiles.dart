part of '../action.dart';

@Riverpod(keepAlive: true)
class ProfilesAction extends _$ProfilesAction {
  CoreController get _core => ref.read(coreHandlerProvider);

  @override
  void build() {}

  void updateCurrentSelectedMap(String groupName, String proxyName) {
    final currentProfile = ref.read(currentProfileProvider);
    if (currentProfile != null &&
        currentProfile.selectedMap[groupName] != proxyName) {
      final selectedMap = Map<String, String>.from(currentProfile.selectedMap)
        ..[groupName] = proxyName;
      ref
          .read(profilesProvider.notifier)
          .put(currentProfile.copyWith(selectedMap: selectedMap));
    }
  }

  /// Deletes a profile and offers an undo for as long as the notice stays
  /// up (the action-message floor). The snapshot is memory-only: once the
  /// notice expires, the deletion is final.
  Future<void> deleteProfile(int id) async {
    final profiles = ref.read(profilesProvider);
    final index = profiles.indexWhere((e) => e.id == id);
    final profile = index == -1 ? null : profiles[index];
    final wasCurrent = ref.read(currentProfileIdProvider) == id;
    final wasRunning = ref.read(isStartProvider);
    Uint8List? fileBytes;
    if (profile != null) {
      final file = File(await appPath.getProfilePath(id.toString()));
      if (await file.exists()) {
        fileBytes = await file.readAsBytes();
      }
    }
    await ref.read(profilesProvider.notifier).del(id);
    await clearEffect(id);
    if (wasCurrent) {
      final remaining = ref.read(profilesProvider);
      if (remaining.isNotEmpty) {
        ref.read(currentProfileIdProvider.notifier).value = remaining.first.id;
      } else {
        ref.read(currentProfileIdProvider.notifier).value = null;
        unawaited(ref.read(setupActionProvider.notifier).setRunning(false));
      }
    }
    if (profile == null) {
      return;
    }
    final appLocalizations = currentAppLocalizations;
    dialogs.showNotifier(
      appLocalizations.profileDeleted(profile.realLabel),
      actionState: MessageActionState(
        actionText: appLocalizations.undo,
        action: () {
          unawaited(
            _undoDeleteProfile(
              profile,
              index,
              fileBytes,
              wasCurrent: wasCurrent,
              wasRunning: wasRunning,
            ),
          );
        },
      ),
    );
  }

  Future<void> _undoDeleteProfile(
    Profile profile,
    int index,
    Uint8List? fileBytes, {
    required bool wasCurrent,
    required bool wasRunning,
  }) async {
    if (fileBytes != null) {
      final file = File(await appPath.getProfilePath(profile.id.toString()));
      await file.create(recursive: true);
      await file.safeWriteAsBytes(fileBytes);
    }
    await ref.read(profilesProvider.notifier).restore(profile, index);
    unawaited(refreshSingBoxDegradations(ref, profile.id));
    if (wasCurrent) {
      ref.read(currentProfileIdProvider.notifier).value = profile.id;
      if (wasRunning && !ref.read(isStartProvider)) {
        unawaited(ref.read(setupActionProvider.notifier).setRunning(true));
      }
    }
  }

  Future<String> validateConfigWithData(String data) async {
    return _core.validateConfigWithData(data);
  }

  Future<void> autoUpdateProfiles() async {
    for (final id in [
      for (final profile in ref.read(profilesProvider)) profile.id,
    ]) {
      final profile = ref.read(profilesProvider).getProfile(id);
      if (profile == null || !profile.autoUpdate) continue;
      final isNotNeedUpdate = profile.lastUpdateDate
          ?.add(profile.autoUpdateDuration)
          .isBeforeNow;
      if (isNotNeedUpdate == false || profile.type != ProfileType.url) {
        continue;
      }
      try {
        await updateProfile(profile);
      } catch (e) {
        commonPrint.log(compactError(e), logLevel: LogLevel.warning);
      }
    }
  }

  void putProfile(Profile profile) {
    ref.read(profilesProvider.notifier).put(profile);
    unawaited(refreshSingBoxDegradations(ref, profile.id));
    if (ref.read(currentProfileIdProvider) != null) return;
    ref.read(currentProfileIdProvider.notifier).value = profile.id;
  }

  /// Import success summary plus next step; also the log trace.
  Future<void> announceImported(Profile profile) async {
    final appLocalizations = currentAppLocalizations;
    final counts = await profileCountsTask(
      await appPath.getProfilePath(profile.id.toString()),
    );
    commonPrint.log(
      'profile imported: ${profile.realLabel} '
      'nodes=${counts?.proxies} rules=${counts?.rules}',
    );
    final summary = counts == null
        ? appLocalizations.profileImportedSummaryUnknown(profile.realLabel)
        : appLocalizations.profileImportedSummary(
            profile.realLabel,
            counts.proxies,
            counts.rules,
          );
    final nextStep = ref.read(currentProfileIdProvider) == profile.id
        ? appLocalizations.profileImportedNextStepCurrent
        : appLocalizations.profileImportedNextStepOther;
    dialogs.showNotifier('$summary$nextStep', level: MessageLevel.success);
  }

  Future<void> updateProfiles() async {
    for (final id in [
      for (final profile in ref.read(profilesProvider)) profile.id,
    ]) {
      final profile = ref.read(profilesProvider).getProfile(id);
      if (profile == null || profile.type != ProfileType.url) continue;
      await updateProfile(profile, showLoading: true);
    }
  }

  Future<void> updateProfile(
    Profile profile, {
    bool showLoading = false,
  }) async {
    final operation = showLoading
        ? ref.read(updatingKeysProvider.notifier).start(profile.updatingKey)
        : null;
    try {
      ref.read(profilesProvider.notifier).put(profile);
      final updated = await profile.update(
        validate: (path, key) => _core.validateProfile(path, key),
      );
      // The download can take minutes; edits and deletes made meanwhile win.
      final latest = ref.read(profilesProvider).getProfile(profile.id);
      if (latest == null) {
        await clearEffect(profile.id);
        return;
      }
      final newProfile = latest.copyWith(
        label: latest.label.takeFirstValid([updated.label]),
        subscriptionInfo: updated.subscriptionInfo,
        lastUpdateDate: updated.lastUpdateDate,
      );
      ref.read(profilesProvider.notifier).put(newProfile);
      unawaited(refreshSingBoxDegradations(ref, profile.id));
      if (profile.id == ref.read(currentProfileIdProvider)) {
        ref
            .read(setupActionProvider.notifier)
            .applyProfileDebounce(silence: true);
      }
    } finally {
      if (operation != null) {
        ref
            .read(updatingKeysProvider.notifier)
            .stop(profile.updatingKey, operation);
      }
    }
  }

  Future<void> addProfileFormFile() async {
    final platformFile = await globalState.safeRun(picker.pickerFile);
    if (platformFile == null) return;
    final bytes = await platformFile.readBytes();
    globalState.navigatorKey.currentState?.popUntil((route) => route.isFirst);
    ref.read(currentPageLabelProvider.notifier).toProfiles();
    final profile = await globalState.loadingRun(
      tag: LoadingTag.profiles,
      () => _withAgeSecretKey(
        Profile.normal(label: platformFile.name),
        (profile) => profile.saveFile(
          bytes,
          validate: (path, key) => _core.validateProfile(path, key),
        ),
      ),
      title: currentAppLocalizations.addProfile,
    );
    if (profile != null) {
      putProfile(profile);
      await announceImported(profile);
    }
  }

  /// Creates a file profile from rendered Clash YAML, as the universal
  /// import does. The core validates the file before it is stored, so a
  /// broken render never becomes a profile.
  Future<Profile> addUniversalProfile(String label, String yaml) async {
    final profile = Profile.normal(label: label);
    final saved = await profile.saveFile(
      Uint8List.fromList(utf8.encode(yaml)),
      validate: (path, key) => _core.validateProfile(path, key),
    );
    putProfile(saved);
    return saved;
  }

  /// Creates a file profile from a native sing-box JSON config, stored
  /// byte for byte. The mihomo core does not judge it — validation is
  /// the structural sing-box check, and the own check of the kernel at
  /// switch time stays the deep verdict.
  Future<Profile> addNativeSingBoxProfile(String label, String jsonText) async {
    final profile = Profile.normal(label: label);
    final saved = await profile.saveFile(
      Uint8List.fromList(utf8.encode(jsonText)),
      validate: (path, _) async {
        final text = await File(path).readAsString();
        final problem = nativeSingBoxConfigProblem(text);
        return problem == null
            ? ''
            : singBoxMsgText(currentAppLocalizations, SingBoxMessage(problem));
      },
    );
    putProfile(saved);
    return saved;
  }

  void touchProfile(int id) {
    final profile = ref.read(profilesProvider).getProfile(id);
    if (profile == null) return;
    ref
        .read(profilesProvider.notifier)
        .put(profile.copyWith(lastUpdateDate: DateTime.now()));
  }

  void _showProfiles() {
    if (globalState.navigatorKey.currentState?.canPop() ?? false) {
      globalState.navigatorKey.currentState?.popUntil((route) => route.isFirst);
    }
    ref.read(currentPageLabelProvider.notifier).value = PageLabel.profiles;
  }

  Future<void> addProfileFromLink(
    String link, {
    String? label,
    String ageSecretKey = '',
  }) async {
    _showProfiles();
    final profile = await globalState.loadingRun(
      tag: LoadingTag.profiles,
      () => link.isShareLink
          ? _fromShareLinks(Profile.normal(label: label), [link])
          : _withAgeSecretKey(
              Profile.normal(
                label: label,
                url: link,
              ).copyWith(ageSecretKey: ageSecretKey),
              _download,
            ),
      title: currentAppLocalizations.addProfile,
    );
    if (profile != null) {
      putProfile(profile);
      await announceImported(profile);
    }
  }

  /// Ids are taken up front so the list keeps the order of [links]; the share
  /// links among them make up one profile, in the place of the first.
  Future<void> addProfilesFromLinks(List<String> links) async {
    _showProfiles();
    final shareLinks = [
      for (final link in links)
        if (link.isShareLink) link,
    ];
    var imported = 0;
    await globalState.batchRun(
      [
        for (final link in links)
          if (!link.isShareLink)
            (profile: Profile.normal(url: link), shareLinks: const <String>[])
          else if (link == shareLinks.first)
            (profile: Profile.normal(), shareLinks: shareLinks),
      ],
      (item) async {
        putProfile(
          await (item.shareLinks.isEmpty
              ? _download(item.profile)
              : _fromShareLinks(item.profile, item.shareLinks)),
        );
        imported++;
      },
      label: (item) => item.shareLinks.firstOrNull ?? item.profile.url,
      concurrency: maxConcurrentImports,
      tag: LoadingTag.profiles,
    );
    if (imported > 0) {
      commonPrint.log('profiles imported: count=$imported');
      dialogs.showNotifier(
        currentAppLocalizations.profilesImportedCount(imported),
        level: MessageLevel.success,
      );
    }
  }

  Future<Profile> _download(Profile profile) {
    return profile.update(
      validate: (path, key) => _core.validateProfile(path, key),
    );
  }

  Future<Profile> _withAgeSecretKey(
    Profile profile,
    Future<Profile> Function(Profile profile) save,
  ) async {
    try {
      return await save(profile);
    } on AgeSecretKeyRequiredException {
      final key = (await dialogs.showAgeSecretKeyInput())?.trim();
      if (key == null || key.isEmpty) {
        rethrow;
      }
      return save(profile.copyWith(ageSecretKey: key));
    }
  }

  Future<Profile> _fromShareLinks(Profile profile, List<String> links) async {
    final appLocalizations = currentAppLocalizations;
    final decoded = await _core.decodeShareLinks(links);
    final taken = {...reservedCustomProxyNames};
    final proxies = <Map<String, dynamic>>[];
    for (final (index, definitions) in decoded.indexed) {
      if (definitions.isEmpty) {
        throw MessageException(
          links.length == 1
              ? appLocalizations.shareLinksInvalid
              : appLocalizations.shareLinkUnreadable(links[index]),
        );
      }
      for (final definition in definitions) {
        final name = freeProxyName(linkProxyName(definition), taken);
        proxies.add({...definition, 'name': name});
      }
    }
    final first = proxies.first['name'] as String;
    final label = proxies.length == 1
        ? first
        : appLocalizations.proxiesProfileLabel(first, proxies.length);
    final config = await encodeYamlTask({'proxies': proxies});
    return profile
        .copyWith(label: profile.label.takeFirstValid([label]))
        .saveFile(
          utf8.encode(config),
          validate: (path, _) => _core.validateConfig(path),
        );
  }

  Future<void> addProfileFormQrCode() async {
    final url = await globalState.safeRun(picker.pickerConfigQRCode);
    if (url == null) return;
    unawaited(addProfileFromLink(url));
  }

  Future<void> clearEffect(int profileId) async {
    unawaited(removeSingBoxDegradations(ref, profileId));
    final profilePath = await appPath.getProfilePath(profileId.toString());
    final profileFile = File(profilePath);
    final isExists = await profileFile.exists();
    if (isExists) {
      await profileFile.safeDelete(recursive: true);
    }
    try {
      final error = await _core.clearEffect(profileId);
      if (error.isNotEmpty) {
        commonPrint.log(error, logLevel: LogLevel.warning);
      }
    } catch (error) {
      commonPrint.log(
        'clearEffect($profileId) failed: $error',
        logLevel: coreFailureLogLevel(error),
      );
    }
  }
}

/// Names the core registers first; a group may still take GLOBAL.
const reservedProxyNames = {
  'DIRECT',
  'REJECT',
  'REJECT-DROP',
  'COMPATIBLE',
  'PASS',
  'PASS-RULE',
};

const reservedCustomProxyNames = {...reservedProxyNames, 'GLOBAL'};

final _unnamedLinkPattern = RegExp(r'^(-\d+)?$');

String linkProxyName(Map<String, dynamic> definition) {
  final name = definition['name']?.toString().trim() ?? '';
  if (!_unnamedLinkPattern.hasMatch(name)) {
    return name;
  }
  return definition['server']?.toString() ?? definition['type'].toString();
}

String _numberedName(String base, int index) =>
    '$base-${index.toString().padLeft(2, '0')}';

String freeProxyName(String base, Set<String> taken) {
  var name = base;
  for (var index = 1; !taken.add(name); index++) {
    name = _numberedName(base, index);
  }
  return name;
}
