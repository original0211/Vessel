import 'package:flutter/foundation.dart';
import 'package:kfusion/l10n/l10n.dart';

/// A user-facing sing-box sentence, named so its producer never writes
/// the sentence itself; presentation renders the code per reader.
enum SingBoxMsg {
  runningTun,
  runningSystemProxy,
  runningNativeTun,
  runningNativeProxy,
  runningRenderedTun,
  runningRenderedProxy,
  runningUntranslatedSuffix,
  crashedExit,
  detailEmptyOrUnknownClash,
  detailNativeForMihomo,
  detailNativeNoClashApi,
  detailNoUsableOutbound,
  detailNoUsableOutboundSummary,
  detailPanelUnresponsive,
  detailMihomoStopFailed,
  detailMihomoStopUnreleased,
  dropProtocols,
  dropNodesUnusable,
  dropGroupsDead,
  dropGroupTypes,
  dropRejectMembers,
  dropRules,
  dropOthers,
  startAlreadyRunning,
  startExitedEarly,
  startNotReady,
  switchPortNotReleased,
  downloadRouteDirect,
  downloadRouteSystemProxy,
  downloadRouteAppProxy,
  downloadFailedAllRoutes,
  downloadFailedHttp,
  downloadUnsupportedArch,
  downloadTimeout,
  downloadFailedGeneric,
  downloadChecksumMismatch,
  downloadNoBinaryInArchive,
  nativeInvalidJson,
  nativeTopNotObject,
  nativeMissingOutbounds,
  portBusyUnknown,
  portBusyLeftoverSingBox,
  portBusyOwnMihomo,
  portBusyUnknownProgram,
  portBusyNamedProgram,
}

/// One coded sentence: its [SingBoxMsg] plus the values its template
/// fills in — numbers, enum names and user data only; an outside
/// program's words ride [rawTail], never a template.
class SingBoxMessage {
  const SingBoxMessage(this.code, {this.args = const {}, this.rawTail = ''});

  final SingBoxMsg code;
  final Map<String, Object> args;

  /// An outside program's own words, kept untranslated.
  final String rawTail;

  @override
  bool operator ==(Object other) =>
      other is SingBoxMessage &&
      other.code == code &&
      other.rawTail == rawTail &&
      mapEquals(other.args, args);

  @override
  int get hashCode => Object.hash(code, rawTail, args.length);
}

/// A failure's detail line as structure: coded segments, then the
/// failing layer's raw words, joined by [joiner] as the producer chose.
class SingBoxDetail {
  const SingBoxDetail({
    this.messages = const [],
    this.rawDetail = '',
    this.joiner = '',
  });

  static const empty = SingBoxDetail();

  final List<SingBoxMessage> messages;

  /// External or not-yet-coded text, presented as it arrived.
  final String rawDetail;
  final String joiner;

  bool get isEmpty => messages.isEmpty && rawDetail.isEmpty;

  @override
  bool operator ==(Object other) =>
      other is SingBoxDetail &&
      other.rawDetail == rawDetail &&
      other.joiner == joiner &&
      listEquals(other.messages, messages);

  @override
  int get hashCode => Object.hash(rawDetail, joiner, messages.length);
}

int _intArg(Map<String, Object> args, String name) =>
    (args[name] as num?)?.toInt() ?? 0;

Object _arg(Map<String, Object> args, String name) => args[name] ?? '';

/// Renders one coded sentence in [l10n]'s language.
String singBoxMsgText(AppLocalizations l10n, SingBoxMessage message) {
  final args = message.args;
  return switch (message.code) {
    SingBoxMsg.runningTun => l10n.singBoxStatusRunningTun,
    SingBoxMsg.runningSystemProxy => l10n.singBoxStatusRunningSystemProxy(
      _intArg(args, 'port'),
    ),
    SingBoxMsg.runningNativeTun => l10n.singBoxStatusRunningNativeTun(
      _intArg(args, 'port'),
    ),
    SingBoxMsg.runningNativeProxy => l10n.singBoxStatusRunningNativeProxy(
      _intArg(args, 'port'),
    ),
    SingBoxMsg.runningRenderedTun => l10n.singBoxStatusRunningRenderedTun(
      _intArg(args, 'port'),
    ),
    SingBoxMsg.runningRenderedProxy => l10n.singBoxStatusRunningRenderedProxy(
      _intArg(args, 'port'),
    ),
    SingBoxMsg.runningUntranslatedSuffix =>
      l10n.singBoxStatusUntranslatedSuffix(_intArg(args, 'count')),
    SingBoxMsg.crashedExit => l10n.singBoxStatusCrashed(_intArg(args, 'code')),
    SingBoxMsg.detailEmptyOrUnknownClash =>
      l10n.singBoxDetailEmptyOrUnknownClash,
    SingBoxMsg.detailNativeForMihomo => l10n.singBoxDetailNativeForMihomo,
    SingBoxMsg.detailNativeNoClashApi => l10n.singBoxDetailNativeNoClashApi,
    SingBoxMsg.detailNoUsableOutbound => l10n.singBoxDetailNoUsableOutbound,
    SingBoxMsg.detailNoUsableOutboundSummary =>
      l10n.singBoxDetailNoUsableOutboundSummary,
    SingBoxMsg.detailPanelUnresponsive => l10n.singBoxDetailPanelUnresponsive,
    SingBoxMsg.detailMihomoStopFailed => l10n.singBoxDetailMihomoStopFailed,
    SingBoxMsg.detailMihomoStopUnreleased =>
      l10n.singBoxDetailMihomoStopUnreleased,
    SingBoxMsg.dropProtocols => l10n.singBoxDropProtocols(
      _arg(args, 'entries'),
    ),
    SingBoxMsg.dropNodesUnusable => l10n.singBoxDropNodesUnusable(
      _intArg(args, 'count'),
    ),
    SingBoxMsg.dropGroupsDead => l10n.singBoxDropGroupsDead(
      _intArg(args, 'count'),
    ),
    SingBoxMsg.dropGroupTypes => l10n.singBoxDropGroupTypes(
      _intArg(args, 'count'),
    ),
    SingBoxMsg.dropRejectMembers => l10n.singBoxDropRejectMembers(
      _intArg(args, 'count'),
    ),
    SingBoxMsg.dropRules => l10n.singBoxDropRules(_intArg(args, 'count')),
    SingBoxMsg.dropOthers => l10n.singBoxDropOthers(_intArg(args, 'count')),
    SingBoxMsg.startAlreadyRunning => l10n.singBoxDetailStartAlreadyRunning,
    SingBoxMsg.startExitedEarly => l10n.singBoxDetailStartExitedEarly,
    SingBoxMsg.startNotReady => l10n.singBoxDetailStartNotReady(
      _intArg(args, 'seconds'),
    ),
    SingBoxMsg.switchPortNotReleased => l10n.singBoxDetailSwitchPortNotReleased(
      _intArg(args, 'port'),
    ),
    SingBoxMsg.downloadRouteDirect => l10n.singBoxDownloadRouteDirect,
    SingBoxMsg.downloadRouteSystemProxy => l10n.singBoxDownloadRouteSystemProxy,
    SingBoxMsg.downloadRouteAppProxy => l10n.singBoxDownloadRouteAppProxy,
    SingBoxMsg.downloadFailedAllRoutes => l10n.singBoxDownloadFailedAllRoutes(
      _arg(args, 'routes'),
    ),
    SingBoxMsg.downloadFailedHttp => l10n.singBoxDownloadFailedHttp(
      _intArg(args, 'statusCode'),
    ),
    SingBoxMsg.downloadUnsupportedArch => l10n.singBoxDownloadUnsupportedArch(
      _arg(args, 'arch'),
    ),
    SingBoxMsg.downloadTimeout => l10n.singBoxDownloadTimeout,
    SingBoxMsg.downloadFailedGeneric => l10n.singBoxDownloadFailedGeneric,
    SingBoxMsg.downloadChecksumMismatch => l10n.singBoxDownloadChecksumMismatch,
    SingBoxMsg.downloadNoBinaryInArchive =>
      l10n.singBoxDownloadNoBinaryInArchive,
    SingBoxMsg.nativeInvalidJson => l10n.singBoxNativeInvalidJson,
    SingBoxMsg.nativeTopNotObject => l10n.singBoxNativeTopNotObject,
    SingBoxMsg.nativeMissingOutbounds => l10n.singBoxNativeMissingOutbounds,
    SingBoxMsg.portBusyUnknown => l10n.singBoxPortBusyUnknown(
      _intArg(args, 'port'),
    ),
    SingBoxMsg.portBusyLeftoverSingBox => l10n.singBoxPortBusyLeftover(
      _intArg(args, 'port'),
      _intArg(args, 'pid'),
    ),
    SingBoxMsg.portBusyOwnMihomo => l10n.singBoxPortBusyOwnMihomo(
      _intArg(args, 'port'),
      _intArg(args, 'pid'),
    ),
    SingBoxMsg.portBusyUnknownProgram => l10n.singBoxPortBusyUnknownProgram(
      _intArg(args, 'port'),
      _intArg(args, 'pid'),
    ),
    SingBoxMsg.portBusyNamedProgram => l10n.singBoxPortBusyNamedProgram(
      _intArg(args, 'port'),
      _arg(args, 'name'),
      _intArg(args, 'pid'),
    ),
  };
}

/// Renders a structured detail line in [l10n]'s language.
String singBoxDetailText(AppLocalizations l10n, SingBoxDetail detail) {
  final parts = [
    for (final message in detail.messages) singBoxMsgText(l10n, message),
    if (detail.rawDetail.isNotEmpty) detail.rawDetail,
  ];
  return parts.join(detail.joiner);
}
