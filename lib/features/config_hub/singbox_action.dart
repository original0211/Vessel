import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:kfusion/common/common.dart';
import 'package:kfusion/enum/enum.dart';
import 'package:kfusion/core/singbox/singbox_binary.dart';
import 'package:kfusion/core/singbox/singbox_runner.dart';
import 'package:kfusion/features/config_hub/core_kind.dart';
import 'package:kfusion/features/config_hub/core_switch.dart';
import 'package:kfusion/features/config_hub/singbox_degradations.dart';
import 'package:kfusion/features/config_hub/singbox_message.dart';
import 'package:kfusion/features/config_hub/singbox_native.dart';
import 'package:kfusion/features/config_hub/singbox_render.dart';
import 'package:kfusion/features/config_hub/singbox_speedtest.dart';
import 'package:kfusion/models/models.dart';
import 'package:kfusion/plugins/singbox.dart';
import 'package:kfusion/providers/providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

enum SingBoxState { idle, starting, running, stopping, error }

/// Whether a stop was confirmed by the runtime, or must be shown as
/// still running with a retry offered.
enum SingBoxStopOutcome { stopped, unconfirmed }

/// Why a stop settled the way it did; the three unconfirmed causes stay
/// distinct in the log instead of merging into one line.
enum SingBoxStopReason { confirmed, refused, timeout, error }

class SingBoxStopResult {
  const SingBoxStopResult(this.outcome, this.reason, this.ledger);

  final SingBoxStopOutcome outcome;
  final SingBoxStopReason reason;

  /// Ledger snapshot from the native report; empty off Android.
  final String ledger;
}

/// One [APP] line per stop attempt, naming the cause and the ledger
/// snapshot the native side was left with.
String singBoxStopLogLine(SingBoxStopResult result) {
  final ledger = result.ledger.isEmpty ? '' : ' ledger=${result.ledger}';
  return result.outcome == SingBoxStopOutcome.stopped
      ? 'sing-box stop confirmed$ledger'
      : 'sing-box stop unconfirmed: reason=${result.reason.name}$ledger; '
            'still shown running';
}

/// Runs one stop: [onStopping] fires synchronously so the UI shows
/// disconnecting before any await, then [mechanics] must confirm the
/// stop within [timeout]. A false answer, a throw and a timeout all
/// read unconfirmed — never as stopped.
Future<SingBoxStopResult> runSingBoxStop({
  required Future<SingBoxStopReport> Function() mechanics,
  required Duration timeout,
  required void Function() onStopping,
}) async {
  onStopping();
  try {
    final report = await mechanics().timeout(timeout);
    return report.stopped
        ? SingBoxStopResult(
            SingBoxStopOutcome.stopped,
            SingBoxStopReason.confirmed,
            report.ledger,
          )
        : SingBoxStopResult(
            SingBoxStopOutcome.unconfirmed,
            SingBoxStopReason.refused,
            report.ledger,
          );
  } on TimeoutException {
    return const SingBoxStopResult(
      SingBoxStopOutcome.unconfirmed,
      SingBoxStopReason.timeout,
      '',
    );
  } catch (_) {
    return const SingBoxStopResult(
      SingBoxStopOutcome.unconfirmed,
      SingBoxStopReason.error,
      '',
    );
  }
}

/// Level for a sing-box process line entering the app log buffer.
LogLevel singBoxLineLevel(String line) {
  final upper = line.toUpperCase();
  if (upper.contains('FATAL') || upper.contains('ERROR')) {
    return LogLevel.error;
  }
  if (upper.contains('WARN')) {
    return LogLevel.warning;
  }
  return LogLevel.info;
}

class SingBoxStatus {
  const SingBoxStatus({
    required this.state,
    this.message,
    this.messageSuffix,
    this.unsupportedCount = 0,
    this.switchStage,
    this.switchTarget,
    this.switchFrom,
    this.failure,
    this.failedStage,
    this.restored = false,
    this.stageDetail = '',
    this.stageRoute,
    this.failureDetail = SingBoxDetail.empty,
  });

  final SingBoxState state;
  final SingBoxMessage? message;

  /// A coded tail on [message], such as the untranslated-rules note.
  final SingBoxMessage? messageSuffix;
  final int unsupportedCount;

  /// Stage of an in-flight core switch; null outside one.
  final CoreSwitchStage? switchStage;

  /// The core a switch is heading to, or the one the last switch wanted.
  final CoreKind? switchTarget;

  /// The core that ran before the last switch, when one did.
  final CoreKind? switchFrom;

  /// Why the last switch failed; null when it succeeded or none ran.
  final CoreSwitchFailure? failure;

  /// The stage the last switch failed in; null when preflight rejected
  /// it before anything was touched.
  final CoreSwitchStage? failedStage;

  /// After a failed switch, whether the previous core is running again.
  final bool restored;

  /// Live detail for the current stage, such as a download percent.
  final String stageDetail;

  /// The download route a stage detail names, when it names one.
  final SingBoxMessage? stageRoute;

  /// The failing layer's own message, shown under the failure sentence.
  final SingBoxDetail failureDetail;
}

const int singBoxMixedPort = 7890;
const int singBoxClashApiPort = 9091;

final singBoxActionProvider =
    AsyncNotifierProvider<SingBoxAction, SingBoxStatus>(SingBoxAction.new);

/// A profile made ready for the kernel: a rendered config, or a
/// native one fed verbatim with its own declared panel endpoint.
typedef _PreparedSingBox = ({
  SingBoxRenderResult? rendered,
  String? nativeText,
  String secret,
  int apiPort,
  int mixedPort,
});

class SingBoxAction extends AsyncNotifier<SingBoxStatus> {
  SingBoxRunner? _runner;
  SingBoxClashApi? _api;
  var _switching = false;

  /// The mixed port the running config actually bound.
  var _appliedMixedPort = singBoxMixedPort;

  static const _stopTimeout = Duration(seconds: 30);
  static const _startTimeout = Duration(seconds: 45);
  // Above the plugin's 90s poll, so Dart acts on the service's own verdict.
  static const _singBoxStartTimeout = Duration(seconds: 95);
  // Covers the plugin's two 30s check attempts plus intent overhead.
  static const _checkTimeout = Duration(seconds: 75);
  static const _applyTimeout = Duration(seconds: 30);

  @override
  Future<SingBoxStatus> build() async {
    if (system.isWindows) {
      unawaited(_reclaimStartupOrphans());
    }
    if (system.isAndroid) {
      final running = await singBoxService?.isRunning() ?? false;
      if (running) {
        return const SingBoxStatus(
          state: SingBoxState.running,
          message: SingBoxMessage(SingBoxMsg.runningTun),
        );
      }
    }
    return const SingBoxStatus(state: SingBoxState.idle);
  }

  SingBoxClashApi? get api => _api;

  Future<void> start() async {
    if (state.value?.state == SingBoxState.running) {
      return;
    }
    await switchCore(CoreKind.singbox);
  }

  /// Makes [target] the running core on the current profile: the profile
  /// is rendered for the target, the running core stops, the target
  /// starts and takes the profile over, and a failure anywhere restores
  /// the core that ran before.
  Future<void> switchCore(CoreKind target) async {
    if (_switching ||
        state.value?.state == SingBoxState.starting ||
        state.value?.state == SingBoxState.stopping) {
      return;
    }
    _switching = true;
    commonPrint.log('core switch requested: target=${target.name}');
    final before = state.value;
    try {
      await _runSwitch(target);
    } catch (error) {
      commonPrint.log(
        'Core switch failed unexpectedly: $error',
        logLevel: LogLevel.error,
      );
      state = AsyncData(
        SingBoxStatus(
          state: before?.state == SingBoxState.starting
              ? SingBoxState.idle
              : before?.state ?? SingBoxState.idle,
          message: before?.message,
          switchTarget: target,
          failure: CoreSwitchFailure.unknown,
        ),
      );
    } finally {
      _switching = false;
    }
  }

  Future<void> _runSwitch(CoreKind target) async {
    final singBoxRunning = await _singBoxRunningNow();
    final CoreKind? runningCore = singBoxRunning
        ? CoreKind.singbox
        : ref.read(isStartProvider)
        ? CoreKind.mihomo
        : null;
    if (runningCore == target) {
      await ref.read(activeCoreKindProvider.notifier).set(target);
      final profileId = ref.read(currentProfileProvider)?.id;
      if (profileId != null) {
        await ref.read(coreKindsProvider.notifier).setKind(profileId, target);
      }
      state = AsyncData(
        target == CoreKind.singbox
            ? SingBoxStatus(
                state: SingBoxState.running,
                message: _plainRunningMessage(),
              )
            : const SingBoxStatus(state: SingBoxState.idle),
      );
      return;
    }
    final original =
        runningCore ??
        ref.read(activeCoreKindProvider).value ??
        CoreKind.mihomo;

    int? profileId;
    _PreparedSingBox? prepared;

    CoreSwitchStage? loggedStage;
    void emitStage(
      CoreSwitchStage stage, {
      String detail = '',
      SingBoxMessage? route,
    }) {
      if (stage != loggedStage) {
        loggedStage = stage;
        commonPrint.log(
          'core switch stage: ${stage.name} target=${target.name} '
          'from=${runningCore?.name}',
        );
      }
      state = AsyncData(
        SingBoxStatus(
          state: SingBoxState.starting,
          switchStage: stage,
          switchTarget: target,
          switchFrom: runningCore,
          stageDetail: detail,
          stageRoute: route,
        ),
      );
    }

    Future<CoreSwitchStepResult> preflight() async {
      const notRenderable = CoreSwitchStepResult(
        failure: CoreSwitchFailure.profileNotRenderable,
      );
      final profile = ref.read(currentProfileProvider);
      if (profile == null) {
        return const CoreSwitchStepResult(failure: CoreSwitchFailure.noProfile);
      }
      profileId = profile.id;
      final yamlText = await readTextFileTask(
        await appPath.getProfilePath(profile.id.toString()),
      );
      if (yamlText == null || yamlText.isEmpty) {
        return const CoreSwitchStepResult(
          failure: CoreSwitchFailure.profileUnreadable,
        );
      }
      if (target == CoreKind.mihomo) {
        return mihomoProfileVerdict(yamlText);
      }
      if (system.isAndroid) {
        if (singBoxService == null) {
          return const CoreSwitchStepResult(
            failure: CoreSwitchFailure.channelUnavailable,
          );
        }
      } else if (!system.isWindows) {
        return const CoreSwitchStepResult(
          failure: CoreSwitchFailure.platformUnsupported,
        );
      }
      if (isNativeSingBoxConfig(yamlText)) {
        final native = prepareNativeSingBox(yamlText);
        final problem = native.problem;
        if (problem != null) {
          return CoreSwitchStepResult(
            failure: CoreSwitchFailure.profileNotRenderable,
            detail: problem,
          );
        }
        final doc = decodeSingBoxConfig(yamlText);
        if (system.isWindows &&
            doc != null &&
            nativeSingBoxUsesTun(doc) &&
            !await isWindowsAdmin()) {
          return const CoreSwitchStepResult(
            failure: CoreSwitchFailure.adminRequired,
          );
        }
        prepared = native.prepared;
      } else {
        final tunEnabled =
            system.isAndroid || await Preferences().getSingBoxTunEnabled();
        if (system.isWindows && tunEnabled && !await isWindowsAdmin()) {
          return const CoreSwitchStepResult(
            failure: CoreSwitchFailure.adminRequired,
          );
        }
        try {
          final clashMap = _asMap(loadPlainYaml(yamlText));
          if (clashMap.isEmpty) {
            return const CoreSwitchStepResult(
              failure: CoreSwitchFailure.profileNotRenderable,
              detail: SingBoxDetail(
                messages: [
                  SingBoxMessage(SingBoxMsg.detailEmptyOrUnknownClash),
                ],
              ),
            );
          }
          final secret = generateSingBoxSecret();
          final rendered = renderSingBoxFromClash(
            clashMap,
            secret: secret,
            tunEnabled: tunEnabled,
            clashApiPort: singBoxClashApiPort,
            mixedPort: singBoxMixedPort,
          );
          if (!_hasUsableOutbound(rendered)) {
            return CoreSwitchStepResult(
              failure: CoreSwitchFailure.profileNotRenderable,
              detail: singBoxNoUsableOutboundDetail(rendered.unsupported),
            );
          }
          prepared = (
            rendered: rendered,
            nativeText: null,
            secret: secret,
            apiPort: singBoxClashApiPort,
            mixedPort: singBoxMixedPort,
          );
        } catch (error) {
          // An unexpected throw is not a verdict on the profile, so the
          // card stays bare and the error lands in the log instead.
          commonPrint.log(
            'sing-box render failed during preflight: $error',
            logLevel: LogLevel.error,
          );
          return notRenderable;
        }
      }
      if (system.isAndroid) {
        // Strictly checked before any core stops, not after.
        final ready = prepared;
        if (ready == null) {
          return const CoreSwitchStepResult(failure: CoreSwitchFailure.unknown);
        }
        try {
          final configPath = await _writePreparedConfig(ready);
          final checkError = await singBoxService!
              .checkConfig(configPath)
              .timeout(_checkTimeout);
          final outcome = singBoxCheckOutcome(checkError);
          if (outcome.failure != null) {
            return outcome;
          }
        } catch (_) {
          return const CoreSwitchStepResult(
            failure: CoreSwitchFailure.channelUnavailable,
          );
        }
      }
      return const CoreSwitchStepResult.ok();
    }

    Future<bool> stopCurrent() async {
      if (runningCore == CoreKind.singbox) {
        return _boundedBool(() async {
          if (!await _stopSingBoxMechanics()) {
            return false;
          }
          return awaitMixedPortRelease(_appliedMixedPort);
        }());
      }
      if (runningCore == CoreKind.mihomo) {
        try {
          await ensureMihomoStopped(
            mihomoRunning: () => ref.read(isStartProvider),
            stopMihomo: () async {
              try {
                return await ref
                    .read(setupActionProvider.notifier)
                    .setRunning(false);
              } catch (error) {
                commonPrint.log(
                  'Unable to stop mihomo during a core switch: $error',
                  logLevel: LogLevel.error,
                );
                return false;
              }
            },
            verifyStopped: () async {
              final settled = await waitForValue(
                read: () async => ref.read(isStartProvider),
                target: false,
                timeout: const Duration(seconds: 5),
                interval: const Duration(milliseconds: 200),
              );
              if (!settled) {
                return false;
              }
              return awaitMixedPortRelease(
                prepared?.mixedPort ?? singBoxMixedPort,
              );
            },
          ).timeout(_stopTimeout);
          return true;
        } catch (_) {
          return false;
        }
      }
      return true;
    }

    Future<CoreSwitchStepResult> startTarget() async {
      if (target == CoreKind.singbox) {
        final ready = prepared;
        if (ready == null) {
          return const CoreSwitchStepResult(failure: CoreSwitchFailure.unknown);
        }
        return _startSingBoxMechanics(
          ready,
          onProgress: (detail, route) =>
              emitStage(CoreSwitchStage.starting, detail: detail, route: route),
        );
      }
      try {
        final started = await ref
            .read(setupActionProvider.notifier)
            .setRunning(true)
            .timeout(_startTimeout);
        if (!started || !ref.read(isStartProvider)) {
          return const CoreSwitchStepResult(
            failure: CoreSwitchFailure.startFailed,
          );
        }
        return const CoreSwitchStepResult.ok();
      } catch (_) {
        return const CoreSwitchStepResult(
          failure: CoreSwitchFailure.startFailed,
        );
      }
    }

    Future<CoreSwitchStepResult> applyTarget() async {
      const applyFailed = CoreSwitchStepResult(
        failure: CoreSwitchFailure.applyFailed,
      );
      if (target == CoreKind.singbox) {
        if (!system.isWindows) {
          return const CoreSwitchStepResult.ok();
        }
        try {
          await systemProxyQueue?.apply(
            ProxyState(
              isStart: true,
              systemProxy: true,
              bassDomain: const [],
              port: prepared?.mixedPort ?? singBoxMixedPort,
            ),
          );
          return const CoreSwitchStepResult.ok();
        } catch (_) {
          return applyFailed;
        }
      }
      try {
        final applied = await ref
            .read(setupActionProvider.notifier)
            .applyProfile(force: true)
            .timeout(_applyTimeout);
        return applied ? const CoreSwitchStepResult.ok() : applyFailed;
      } catch (_) {
        return applyFailed;
      }
    }

    Future<bool> restoreOriginal() async {
      if (target == CoreKind.singbox) {
        // A failed start can leave the service holding the mixed port
        // while its status already reads stopped; stopping is
        // idempotent, so it runs unconditionally.
        await _boundedBool(_stopSingBoxMechanics());
      } else if (ref.read(isStartProvider)) {
        try {
          await ref
              .read(setupActionProvider.notifier)
              .setRunning(false)
              .timeout(_stopTimeout);
        } catch (_) {}
      }
      if (runningCore == null) {
        return true;
      }
      if (original == CoreKind.mihomo) {
        if (ref.read(isStartProvider)) {
          return true;
        }
        final mixedPort = ref.read(patchClashConfigProvider).mixedPort;
        final released = await awaitMixedPortRelease(mixedPort);
        if (!released) {
          commonPrint.log(
            'core switch restore blocked: port $mixedPort still held',
            logLevel: LogLevel.error,
          );
          return false;
        }
        try {
          final started = await ref
              .read(setupActionProvider.notifier)
              .setRunning(true)
              .timeout(_startTimeout);
          if (!started || !ref.read(isStartProvider)) {
            return false;
          }
          // The run flag flips optimistically; only a bound mixed
          // listener proves mihomo actually came back.
          return await waitForValue(
            read: () => checkPortFree(mixedPort),
            target: false,
            timeout: const Duration(seconds: 5),
            interval: const Duration(milliseconds: 200),
          );
        } catch (_) {
          return false;
        }
      }
      if (await _singBoxRunningNow()) {
        return true;
      }
      final ready = prepared ?? await _prepareSingBox();
      if (ready == null) {
        return false;
      }
      final startResult = await _startSingBoxMechanics(ready);
      if (startResult.failure != null) {
        return false;
      }
      if (system.isWindows) {
        try {
          await systemProxyQueue?.apply(
            ProxyState(
              isStart: true,
              systemProxy: true,
              bassDomain: const [],
              port: ready.mixedPort,
            ),
          );
        } catch (_) {
          return false;
        }
      }
      return true;
    }

    final outcome = await runCoreSwitch(
      preflight: preflight,
      stopCurrent: stopCurrent,
      startTarget: startTarget,
      applyTarget: applyTarget,
      restoreOriginal: restoreOriginal,
      onStage: emitStage,
    );

    if (outcome.succeeded) {
      await ref.read(activeCoreKindProvider.notifier).set(target);
      final id = profileId;
      if (id != null) {
        await ref.read(coreKindsProvider.notifier).setKind(id, target);
      }
      final ready = prepared;
      final runningMessage = ready == null ? null : _runningMessage(ready);
      state = AsyncData(
        target == CoreKind.singbox && ready != null
            ? SingBoxStatus(
                state: SingBoxState.running,
                message: runningMessage!.message,
                messageSuffix: runningMessage.suffix,
                unsupportedCount: ready.rendered?.unsupported.length ?? 0,
              )
            : const SingBoxStatus(state: SingBoxState.idle),
      );
      if (target == CoreKind.singbox && ready != null && id != null) {
        final store = ref.read(singBoxDegradationStoreProvider);
        final rendered = ready.rendered;
        if (rendered != null) {
          await store.write(id, rendered.degradations);
        } else {
          await store.writeNative(id);
        }
        ref.invalidate(profileDegradationsProvider(id));
      }
      return;
    }

    final singBoxNow = await _singBoxRunningNow();
    state = AsyncData(
      SingBoxStatus(
        state: singBoxNow ? SingBoxState.running : SingBoxState.idle,
        message: singBoxNow ? _plainRunningMessage() : null,
        switchTarget: target,
        switchFrom: runningCore,
        failure: outcome.failure,
        failedStage: outcome.failedStage,
        restored: outcome.restored,
        failureDetail: outcome.detail,
      ),
    );
  }

  Future<_PreparedSingBox?> _prepareSingBox() async {
    final profile = ref.read(currentProfileProvider);
    if (profile == null) {
      return null;
    }
    final yamlText = await readTextFileTask(
      await appPath.getProfilePath(profile.id.toString()),
    );
    if (yamlText == null || yamlText.isEmpty) {
      return null;
    }
    if (isNativeSingBoxConfig(yamlText)) {
      return prepareNativeSingBox(yamlText).prepared;
    }
    try {
      final clashMap = _asMap(loadPlainYaml(yamlText));
      if (clashMap.isEmpty) {
        return null;
      }
      final secret = generateSingBoxSecret();
      final rendered = renderSingBoxFromClash(
        clashMap,
        secret: secret,
        tunEnabled:
            system.isAndroid || await Preferences().getSingBoxTunEnabled(),
        clashApiPort: singBoxClashApiPort,
        mixedPort: singBoxMixedPort,
      );
      return (
        rendered: rendered,
        nativeText: null,
        secret: secret,
        apiPort: singBoxClashApiPort,
        mixedPort: singBoxMixedPort,
      );
    } catch (_) {
      return null;
    }
  }

  bool _hasUsableOutbound(SingBoxRenderResult rendered) {
    final endpoints = rendered.config['endpoints'];
    if (endpoints is List && endpoints.isNotEmpty) {
      return true;
    }
    final outbounds = rendered.config['outbounds'];
    if (outbounds is! List) {
      return false;
    }
    return outbounds.any(
      (outbound) =>
          outbound is Map &&
          outbound['type'] != 'direct' &&
          outbound['type'] != 'block',
    );
  }

  Future<bool> _singBoxRunningNow() async {
    if (system.isAndroid) {
      try {
        return await singBoxService?.isRunning() ??
            state.value?.state == SingBoxState.running;
      } catch (_) {
        return state.value?.state == SingBoxState.running;
      }
    }
    return _runner?.isRunning ?? false;
  }

  Future<bool> _boundedBool(Future<bool> future) async {
    try {
      return await future.timeout(_stopTimeout);
    } catch (_) {
      return false;
    }
  }

  SingBoxMessage _plainRunningMessage() {
    return system.isAndroid
        ? const SingBoxMessage(SingBoxMsg.runningTun)
        : const SingBoxMessage(
            SingBoxMsg.runningSystemProxy,
            args: {'port': singBoxMixedPort},
          );
  }

  ({SingBoxMessage message, SingBoxMessage? suffix}) _runningMessage(
    _PreparedSingBox ready,
  ) {
    final rendered = ready.rendered;
    if (rendered == null) {
      return (
        message: system.isAndroid
            ? SingBoxMessage(
                SingBoxMsg.runningNativeTun,
                args: {'port': ready.apiPort},
              )
            : SingBoxMessage(
                SingBoxMsg.runningNativeProxy,
                args: {'port': ready.mixedPort},
              ),
        suffix: null,
      );
    }
    final suffix = rendered.unsupported.isEmpty
        ? null
        : SingBoxMessage(
            SingBoxMsg.runningUntranslatedSuffix,
            args: {'count': rendered.unsupported.length},
          );
    return (
      message: system.isAndroid
          ? const SingBoxMessage(
              SingBoxMsg.runningRenderedTun,
              args: {'port': singBoxClashApiPort},
            )
          : const SingBoxMessage(
              SingBoxMsg.runningRenderedProxy,
              args: {'port': singBoxMixedPort},
            ),
      suffix: suffix,
    );
  }

  Future<String> _writePreparedConfig(_PreparedSingBox ready) async {
    final homeDir = await appPath.homeDirPath;
    final configDir = Directory('$homeDir${Platform.pathSeparator}singbox');
    final nativeText = ready.nativeText;
    if (nativeText != null) {
      return writeNativeSingBoxConfig(configDir, nativeText);
    }
    return writeRenderedSingBoxConfig(configDir, ready.rendered!);
  }

  /// Starts the sing-box runtime on a prepared render; on Windows this is
  /// also where the binary is fetched, with progress going to [onProgress].
  Future<CoreSwitchStepResult> _startSingBoxMechanics(
    _PreparedSingBox prepared, {
    void Function(String detail, SingBoxMessage? route)? onProgress,
  }) async {
    if (system.isAndroid) {
      final service = singBoxService;
      if (service == null) {
        return const CoreSwitchStepResult(
          failure: CoreSwitchFailure.channelUnavailable,
        );
      }
      final released = await awaitMixedPortRelease(prepared.mixedPort);
      if (!released) {
        commonPrint.log(
          'sing-box start blocked: port ${prepared.mixedPort} still held',
          logLevel: LogLevel.error,
        );
        return CoreSwitchStepResult(
          failure: CoreSwitchFailure.startFailed,
          detail: SingBoxDetail(
            messages: [
              SingBoxMessage(
                SingBoxMsg.portBusyUnknown,
                args: {'port': prepared.mixedPort},
              ),
            ],
          ),
        );
      }
      String startError;
      try {
        final configPath = await _writePreparedConfig(prepared);
        startError = await service
            .start(configPath)
            .timeout(_singBoxStartTimeout);
      } catch (_) {
        return const CoreSwitchStepResult(
          failure: CoreSwitchFailure.startFailed,
        );
      }
      if (startError.isNotEmpty) {
        return CoreSwitchStepResult(
          failure: CoreSwitchFailure.startFailed,
          detail: SingBoxDetail(rawDetail: startError),
        );
      }
      _api = SingBoxClashApi(port: prepared.apiPort, secret: prepared.secret);
      // RUNNING alone is not readiness; the panel API has to answer.
      final probeDetail = await waitForSingBoxApi(() => _api!.getProxies());
      if (probeDetail != null) {
        return CoreSwitchStepResult(
          failure: CoreSwitchFailure.startFailed,
          detail: probeDetail,
        );
      }
      await _syncModeToSingBox(prepared);
      return const CoreSwitchStepResult.ok();
    }
    if (!system.isWindows) {
      return const CoreSwitchStepResult(
        failure: CoreSwitchFailure.platformUnsupported,
      );
    }
    try {
      final homeDir = await appPath.homeDirPath;
      final stored = await Preferences().getSingBoxBinaryPath();
      var lastPercent = -1;
      SingBoxRouteKind? downloadRoute;
      final binary = await singBoxBinaryManager.ensure(
        executableDir: appPath.executableDirPath,
        homeDir: homeDir,
        storedPath: stored,
        appProxyRoute: (url) =>
            FlClashHttpOverrides.findProxyForReader(ref.read, url),
        onRoute: (kind) => downloadRoute = kind,
        onProgress: (received, total) {
          if (total == null || onProgress == null) return;
          final percent = received * 100 ~/ total;
          if (percent == lastPercent) return;
          lastPercent = percent;
          final route = downloadRoute;
          onProgress(
            '$percent%',
            route == null ? null : SingBoxMessage(singBoxRouteMsg(route)),
          );
        },
      );
      final configDir = Directory('$homeDir${Platform.pathSeparator}singbox');
      final configPath =
          '${configDir.path}${Platform.pathSeparator}config.json';
      // A leftover process would answer probes with a stale secret.
      await reclaimOrphanedSingBoxProcesses(
        executable: binary,
        configPath: configPath,
        corroborationPort: prepared.mixedPort,
        onEvent: (message) =>
            commonPrint.log(message, logLevel: LogLevel.warning),
      );
      if (!await CoreSwitch().awaitPortFree(prepared.mixedPort)) {
        return CoreSwitchStepResult(
          failure: CoreSwitchFailure.startFailed,
          detail: SingBoxDetail(
            messages: [
              await portOccupiedDetail(
                port: prepared.mixedPort,
                singBoxBinary: binary,
              ),
            ],
          ),
        );
      }
      final runner = SingBoxRunner(
        launcher: IoProcessLauncher(),
        onCrash: (code, tail) {
          unawaited(_handleCrash(code, tail));
        },
        onLine: (line) => commonPrint.log(
          'sing-box: $line',
          logLevel: singBoxLineLevel(line),
        ),
        onSlowStart: (message) {
          commonPrint.log(
            'sing-box start slow: code=${message.code.name} '
            'graceSeconds=${message.args['seconds']}',
            logLevel: LogLevel.warning,
          );
          final current = state.value;
          if (current?.state == SingBoxState.starting) {
            state = AsyncData(
              SingBoxStatus(
                state: SingBoxState.starting,
                message: message,
                switchStage: current?.switchStage,
                switchTarget: current?.switchTarget,
                switchFrom: current?.switchFrom,
                stageDetail: current?.stageDetail ?? '',
                stageRoute: current?.stageRoute,
              ),
            );
          }
        },
      );
      final result = await runner.start(
        executable: binary,
        config:
            prepared.rendered?.config ??
            decodeSingBoxConfig(prepared.nativeText ?? '') ??
            const {},
        configText: prepared.nativeText,
        configDir: configDir,
        apiPort: prepared.apiPort,
        secret: prepared.secret,
      );
      if (result.ok) {
        commonPrint.log(
          'sing-box cold start ready: '
          'elapsedMs=${result.readyElapsed?.inMilliseconds} '
          'slow=${result.slowStart}',
        );
      }
      if (!result.ok) {
        commonPrint.log(
          'sing-box start failed: code=${result.message?.code.name} '
          'args=${result.message?.args}',
          logLevel: LogLevel.error,
        );
        final tail = result.tailLines.isEmpty ? '' : result.tailLines.last;
        return CoreSwitchStepResult(
          failure: CoreSwitchFailure.startFailed,
          detail: SingBoxDetail(
            messages: [?result.message],
            rawDetail: [
              result.rawDetail,
              tail,
            ].where((part) => part.isNotEmpty).join(' · '),
            joiner: ' · ',
          ),
        );
      }
      _runner = runner;
      _appliedMixedPort = prepared.mixedPort;
      _api = SingBoxClashApi(port: prepared.apiPort, secret: prepared.secret);
      await _syncModeToSingBox(prepared);
      return const CoreSwitchStepResult.ok();
    } on SingBoxBinaryException catch (error) {
      return CoreSwitchStepResult(
        failure: CoreSwitchFailure.binaryUnavailable,
        detail: SingBoxDetail(
          messages: [error.msg],
          rawDetail: error.msg.rawTail,
        ),
      );
    } catch (_) {
      return const CoreSwitchStepResult(failure: CoreSwitchFailure.startFailed);
    }
  }

  /// Stops the sing-box runtime without touching status or the active
  /// kind; both stop attempts run even when the first one fails.
  Future<bool> _stopSingBoxMechanics() async =>
      (await _stopSingBoxReport()).stopped;

  Future<SingBoxStopReport> _stopSingBoxReport() async {
    var stopped = true;
    if (system.isAndroid) {
      final service = singBoxService;
      if (service == null) {
        return const SingBoxStopReport(
          stopped: false,
          ledger: 'state=none pid=-1',
        );
      }
      final report = await service.stop();
      if (report.stopped) {
        _api = null;
      }
      return report;
    }
    try {
      await systemProxyQueue?.apply(
        ProxyState(
          isStart: false,
          systemProxy: false,
          bassDomain: const [],
          port: _appliedMixedPort,
        ),
      );
    } catch (_) {
      stopped = false;
    }
    try {
      await _runner?.stop();
    } catch (_) {
      stopped = false;
    }
    if (stopped) {
      _runner = null;
      _api = null;
    }
    return SingBoxStopReport(stopped: stopped, ledger: '');
  }

  // Above the plugin's 5s stop poll and the runner's 5s kill wait.
  static const _stopConfirmTimeout = Duration(seconds: 10);

  Future<SingBoxStopOutcome>? _stopInFlight;

  /// Stops sing-box, showing disconnecting from the first frame. Repeat
  /// calls join the in-flight stop instead of reissuing it. Only a
  /// confirmed stop reads idle; an unconfirmed one stays running with
  /// the retry named, so the display never claims a disconnect the
  /// runtime did not confirm.
  Future<SingBoxStopOutcome> stop() {
    return _stopInFlight ??= _stopOnce().whenComplete(
      () => _stopInFlight = null,
    );
  }

  Future<SingBoxStopOutcome> _stopOnce() async {
    final result = await runSingBoxStop(
      mechanics: _stopSingBoxReport,
      timeout: _stopConfirmTimeout,
      onStopping: () {
        state = AsyncData(
          SingBoxStatus(
            state: SingBoxState.stopping,
            message: state.value?.message,
          ),
        );
      },
    );
    commonPrint.log(
      '${singBoxStopLogLine(result)} '
      'mihomoRunning=${ref.read(isStartProvider)} '
      'activeCore=${ref.read(activeCoreKindProvider).value?.name}',
      logLevel: result.outcome == SingBoxStopOutcome.stopped
          ? LogLevel.info
          : LogLevel.warning,
    );
    if (result.outcome == SingBoxStopOutcome.stopped) {
      // Disconnecting stops the runtime only; the persisted core
      // selection stays sing-box so the next connect starts it again.
      state = const AsyncData(SingBoxStatus(state: SingBoxState.idle));
      return result.outcome;
    }
    state = const AsyncData(
      SingBoxStatus(
        state: SingBoxState.running,
        message: SingBoxMessage(SingBoxMsg.stopUnconfirmed),
      ),
    );
    return result.outcome;
  }

  var _startupReclaimDone = false;

  Future<void> _reclaimStartupOrphans() async {
    if (_startupReclaimDone) {
      return;
    }
    _startupReclaimDone = true;
    await reclaimStartupOrphans(
      locateBinary: () async {
        final homeDir = await appPath.homeDirPath;
        return findSingBoxBinary(
          singBoxCandidates(
            executableDir: appPath.executableDirPath,
            homeDir: homeDir,
            storedPath: await Preferences().getSingBoxBinaryPath(),
          ),
        );
      },
      reclaim: (binary) async {
        final homeDir = await appPath.homeDirPath;
        final configPath =
            '$homeDir${Platform.pathSeparator}singbox'
            '${Platform.pathSeparator}config.json';
        var reclaimed = await reclaimOrphanedSingBoxProcesses(
          executable: binary,
          configPath: configPath,
          corroborationPort: singBoxMixedPort,
          onEvent: (message) =>
              commonPrint.log(message, logLevel: LogLevel.warning),
        );
        reclaimed += await reclaimOrphanedSingBoxProcesses(
          executable: binary,
          configPath: singBoxSpeedTestConfigPath(homeDir),
          onEvent: (message) =>
              commonPrint.log(message, logLevel: LogLevel.warning),
        );
        try {
          await singBoxSpeedTestDir(homeDir).delete(recursive: true);
        } catch (_) {}
        return reclaimed;
      },
      portFree: () => CoreSwitch(
        portWaitTimeout: const Duration(seconds: 2),
      ).awaitPortFree(singBoxMixedPort),
      occupiedDetail: (binary) async => portOccupiedLogText(
        await portOccupiedDetail(port: singBoxMixedPort, singBoxBinary: binary),
      ),
      info: (message) => commonPrint.log(message),
      warning: (message) =>
          commonPrint.log(message, logLevel: LogLevel.warning),
    );
  }

  Future<void> _syncModeToSingBox(_PreparedSingBox prepared) async {
    await syncModeToSingBox(
      api: _api,
      rendered: prepared.rendered != null,
      mode: ref.read(patchClashConfigProvider).mode,
      warning: (message) =>
          commonPrint.log(message, logLevel: LogLevel.warning),
    );
  }

  Future<void> _handleCrash(int code, List<String> tail) async {
    commonPrint.log(
      'sing-box exited unexpectedly: '
      'code=${SingBoxMsg.crashedExit.name} exitCode=$code',
      logLevel: LogLevel.error,
    );
    _runner = null;
    _api = null;
    await systemProxyQueue?.apply(
      ProxyState(
        isStart: false,
        systemProxy: false,
        bassDomain: const [],
        port: _appliedMixedPort,
      ),
    );
    state = AsyncData(
      SingBoxStatus(
        state: SingBoxState.error,
        message: SingBoxMessage(
          SingBoxMsg.crashedExit,
          args: {'code': code},
          rawTail: tail.isEmpty ? '' : tail.last,
        ),
      ),
    );
  }
}

Map<String, Object?> _asMap(Object? value) {
  if (value is Map) {
    return {
      for (final MapEntry(:key, :value) in value.entries) key.toString(): value,
    };
  }
  return const {};
}

/// The mihomo preflight verdict for a stored profile: a native
/// sing-box config is refused in plain words, not fed to mihomo.
CoreSwitchStepResult mihomoProfileVerdict(String text) {
  const notRenderable = CoreSwitchStepResult(
    failure: CoreSwitchFailure.profileNotRenderable,
  );
  if (isNativeSingBoxConfig(text)) {
    return const CoreSwitchStepResult(
      failure: CoreSwitchFailure.profileNotRenderable,
      detail: SingBoxDetail(
        messages: [SingBoxMessage(SingBoxMsg.detailNativeForMihomo)],
      ),
    );
  }
  try {
    final parsed = loadPlainYaml(text);
    if (parsed is! Map || parsed.isEmpty) {
      return notRenderable;
    }
  } catch (_) {
    return notRenderable;
  }
  return const CoreSwitchStepResult.ok();
}

/// Makes a native config ready to hand to the kernel verbatim; it
/// must bring its own clash_api for the panel and readiness probe.
({SingBoxDetail? problem, _PreparedSingBox? prepared}) prepareNativeSingBox(
  String text,
) {
  final problemCode = nativeSingBoxConfigProblem(text);
  if (problemCode != null) {
    return (
      problem: SingBoxDetail(messages: [SingBoxMessage(problemCode)]),
      prepared: null,
    );
  }
  final doc = decodeSingBoxConfig(text)!;
  final api = nativeSingBoxClashApi(doc);
  if (api == null) {
    return (
      problem: const SingBoxDetail(
        messages: [SingBoxMessage(SingBoxMsg.detailNativeNoClashApi)],
      ),
      prepared: null,
    );
  }
  return (
    problem: null,
    prepared: (
      rendered: null,
      nativeText: text,
      secret: api.secret,
      apiPort: api.port,
      mixedPort: nativeSingBoxMixedPort(doc) ?? singBoxMixedPort,
    ),
  );
}

/// Writes a rendered config beside its degradation ledger.
Future<String> writeRenderedSingBoxConfig(
  Directory configDir,
  SingBoxRenderResult rendered,
) async {
  await configDir.create(recursive: true);
  final configFile = File(
    '${configDir.path}${Platform.pathSeparator}config.json',
  );
  await configFile.writeAsString(jsonEncode(rendered.config));
  final degradationsFile = File(
    '${configDir.path}${Platform.pathSeparator}degradations.json',
  );
  await degradationsFile.writeAsString(
    jsonEncode([
      for (final degradation in rendered.degradations)
        await singBoxDegradationLedgerEntry(degradation),
    ]),
  );
  return configFile.path;
}

/// Writes a native config byte for byte, dropping a stale ledger.
Future<String> writeNativeSingBoxConfig(
  Directory configDir,
  String text,
) async {
  await configDir.create(recursive: true);
  final configFile = File(
    '${configDir.path}${Platform.pathSeparator}config.json',
  );
  await configFile.writeAsString(text);
  final staleLedger = File(
    '${configDir.path}${Platform.pathSeparator}degradations.json',
  );
  if (await staleLedger.exists()) {
    await staleLedger.delete();
  }
  return configFile.path;
}

/// A mihomo that would not stop, or would not let go, before a sing-box
/// start; the refusal rides as a coded message.
class SingBoxMihomoStopException implements Exception {
  SingBoxMihomoStopException(this.message);

  final SingBoxMessage message;

  @override
  String toString() => 'SingBoxMihomoStopException(${message.code.name})';
}

/// Waits for a stopped core to release its mixed [port]; false when the
/// port stays held past the budget, which every switch path treats as a
/// hard stop rather than starting the next core into a bind failure.
Future<bool> awaitMixedPortRelease(
  int port, {
  Future<bool> Function(int port)? isPortFree,
  Duration timeout = const Duration(seconds: 10),
}) {
  return CoreSwitch(
    isPortFree: isPortFree,
    portWaitTimeout: timeout,
  ).awaitPortFree(port);
}

/// Stops a running mihomo through the run-state chain before a sing-box
/// start. Verification runs even when the run flag already reads stopped:
/// the flag flips optimistically (and a VPN revoke flips it too), while
/// the native listener can still hold the mixed port.
Future<void> ensureMihomoStopped({
  required bool Function() mihomoRunning,
  required Future<bool> Function() stopMihomo,
  Future<bool> Function()? verifyStopped,
}) async {
  if (mihomoRunning() && !await stopMihomo()) {
    throw SingBoxMihomoStopException(
      const SingBoxMessage(SingBoxMsg.detailMihomoStopFailed),
    );
  }
  if (verifyStopped != null && !await verifyStopped()) {
    throw SingBoxMihomoStopException(
      const SingBoxMessage(SingBoxMsg.detailMihomoStopUnreleased),
    );
  }
}

/// Startup self-check for a sing-box left holding the mixed port.
Future<void> reclaimStartupOrphans({
  required Future<String?> Function() locateBinary,
  required Future<int> Function(String binary) reclaim,
  required Future<bool> Function() portFree,
  required Future<String> Function(String binary) occupiedDetail,
  required void Function(String message) info,
  required void Function(String message) warning,
}) async {
  try {
    final binary = await locateBinary();
    if (binary == null) {
      return;
    }
    final reclaimed = await reclaim(binary);
    if (reclaimed > 0) {
      info(
        'startup self-check reclaimed $reclaimed leftover sing-box processes',
      );
    }
    if (!await portFree()) {
      warning('startup self-check: ${await occupiedDetail(binary)}');
    }
  } catch (error) {
    warning(
      'startup self-check failed to reclaim leftover sing-box processes: $error',
    );
  }
}

/// A rendered config starts on sing-box's default mode, so the app's mode is pushed.
Future<void> syncModeToSingBox({
  required SingBoxClashApi? api,
  required bool rendered,
  required Mode mode,
  required void Function(String message) warning,
}) async {
  if (!rendered || api == null) {
    return;
  }
  try {
    await api.patchMode(singBoxClashModeName(mode));
  } catch (error) {
    warning('sing-box mode sync failed: $error');
  }
}

/// The panel client of the bearing core when it is sing-box;
/// mihomo-addressed calls would land on a stopped listener instead.
SingBoxClashApi? bearingSingBoxApi(Ref ref) {
  if (ref.read(singBoxActionProvider).value?.state != SingBoxState.running) {
    return null;
  }
  return ref.read(singBoxActionProvider.notifier).api;
}

typedef SingBoxPanelGroup = ({String type, String now, List<String> all});

/// The bearing panel's group table; empty while sing-box does not bear.
final singBoxPanelGroupsProvider =
    FutureProvider.autoDispose<Map<String, SingBoxPanelGroup>>((ref) async {
      ref.watch(singBoxActionProvider);
      final api = bearingSingBoxApi(ref);
      if (api == null) {
        return const {};
      }
      // A failed fetch stays an error: flattened to an empty table it
      // would read downstream as "the kernel has no groups".
      return parseSingBoxPanelGroups(await api.getProxies());
    });

/// Picks applied to the panel a moment ago, ahead of the refetched
/// table: the tap must move the selection at once, and a failed panel
/// fetch must not freeze it on the stale table. Cleared whenever the
/// core state moves, so a pick never outlives the run it was made in.
final singBoxPanelPickOverridesProvider =
    NotifierProvider<SingBoxPanelPickOverrides, Map<String, String>>(
      SingBoxPanelPickOverrides.new,
    );

class SingBoxPanelPickOverrides extends Notifier<Map<String, String>> {
  @override
  Map<String, String> build() {
    ref.watch(singBoxActionProvider.select((state) => state.value?.state));
    return const {};
  }

  void apply(String groupName, String proxyName) {
    state = {...state, groupName: proxyName};
  }

  void clear(String groupName) {
    if (!state.containsKey(groupName)) return;
    state = {...state}..remove(groupName);
  }
}

Map<String, SingBoxPanelGroup> parseSingBoxPanelGroups(
  Map<String, Object?> data,
) {
  final proxies = data['proxies'];
  if (proxies is! Map) {
    return const {};
  }
  final groups = <String, SingBoxPanelGroup>{};
  for (final entry in proxies.entries) {
    final value = entry.value;
    if (value is! Map || value['all'] is! List) {
      continue;
    }
    groups[entry.key.toString()] = (
      type: value['type']?.toString() ?? '',
      now: value['now']?.toString() ?? '',
      all: [for (final member in value['all'] as List) member.toString()],
    );
  }
  return groups;
}

/// The renderer's auto child under [groupName], replayed on the panel table.
String? singBoxPanelAutoChild(
  Map<String, SingBoxPanelGroup> panel,
  String groupName,
) {
  final parent = panel[groupName];
  if (parent == null || parent.type != 'Selector') {
    return null;
  }
  final urlTestMembers = [
    for (final member in parent.all)
      if (panel[member]?.type == 'URLTest') member,
  ];
  for (final member in urlTestMembers) {
    final taken = panel.keys.toSet()..remove(member);
    if (singBoxAutoGroupTag(groupName, taken) == member) {
      return member;
    }
  }
  return urlTestMembers.length == 1 ? urlTestMembers.single : null;
}

/// The spelling sing-box's clash mode list carries for [mode].
String singBoxClashModeName(Mode mode) {
  return switch (mode) {
    Mode.rule => 'Rule',
    Mode.global => 'Global',
    Mode.direct => 'Direct',
  };
}

/// Names an occupied port's holder: this app's leftover sing-box,
/// its mihomo core process, or a foreign program by image name.
Future<SingBoxMessage> portOccupiedDetail({
  required int port,
  required String singBoxBinary,
  Future<PortOwnerInfo?> Function(int port)? findOwner,
}) async {
  final owner = await (findOwner ?? findListeningPortOwner)(port);
  if (owner == null) {
    return SingBoxMessage(SingBoxMsg.portBusyUnknown, args: {'port': port});
  }
  if (owner.executablePath.isNotEmpty &&
      windowsPathsEqual(owner.executablePath, singBoxBinary)) {
    return SingBoxMessage(
      SingBoxMsg.portBusyLeftoverSingBox,
      args: {'port': port, 'pid': owner.pid},
    );
  }
  final imageName = owner.imageName.isNotEmpty
      ? owner.imageName
      : owner.executablePath.split('\\').last;
  if (imageName.toLowerCase() == 'vesselcore.exe') {
    return SingBoxMessage(
      SingBoxMsg.portBusyOwnMihomo,
      args: {'port': port, 'pid': owner.pid},
    );
  }
  if (imageName.isEmpty) {
    return SingBoxMessage(
      SingBoxMsg.portBusyUnknownProgram,
      args: {'port': port, 'pid': owner.pid},
    );
  }
  return SingBoxMessage(
    SingBoxMsg.portBusyNamedProgram,
    args: {'port': port, 'name': imageName, 'pid': owner.pid},
  );
}

/// The occupied-port sentence as an English diagnostic, for log lines
/// that report it outside the presented detail channel.
String portOccupiedLogText(SingBoxMessage message) {
  final port = message.args['port'];
  final pid = message.args['pid'];
  return switch (message.code) {
    SingBoxMsg.portBusyUnknown =>
      'port $port is still held by another program (owner unknown); '
          'sing-box not started',
    SingBoxMsg.portBusyLeftoverSingBox =>
      'port $port is still held by a leftover sing-box (PID $pid); '
          'sing-box not started',
    SingBoxMsg.portBusyOwnMihomo =>
      "port $port is still held by this app's mihomo core process "
          '(PID $pid); sing-box not started',
    SingBoxMsg.portBusyUnknownProgram =>
      'port $port is still held by an unknown program (PID $pid); '
          'sing-box not started',
    SingBoxMsg.portBusyNamedProgram =>
      'port $port is still held by ${message.args['name']} (PID $pid); '
          'sing-box not started',
    _ => 'port $port is still occupied; sing-box not started',
  };
}

/// Polls [probe] until it answers; on timeout, the coded detail.
Future<SingBoxDetail?> waitForSingBoxApi(
  Future<void> Function() probe, {
  Duration timeout = const Duration(seconds: 10),
  Duration interval = const Duration(milliseconds: 500),
  Future<void> Function(Duration duration)? pause,
}) async {
  final deadline = DateTime.now().add(timeout);
  Object? lastError;
  while (true) {
    try {
      await probe();
      return null;
    } catch (error) {
      lastError = error;
    }
    if (!DateTime.now().isBefore(deadline)) {
      return SingBoxDetail(
        messages: const [SingBoxMessage(SingBoxMsg.detailPanelUnresponsive)],
        rawDetail: '（$lastError）',
      );
    }
    await (pause?.call(interval) ?? Future<void>.delayed(interval));
  }
}

/// Polls [read] until it yields [target]; gives up after [timeout].
Future<bool> waitForValue<T>({
  required Future<T> Function() read,
  required T target,
  Duration timeout = const Duration(seconds: 15),
  Duration interval = const Duration(milliseconds: 200),
  Future<void> Function(Duration duration)? pause,
}) async {
  final deadline = DateTime.now().add(timeout);
  while (true) {
    if (await read() == target) {
      return true;
    }
    if (!DateTime.now().isBefore(deadline)) {
      return false;
    }
    await (pause?.call(interval) ?? Future<void>.delayed(interval));
  }
}
