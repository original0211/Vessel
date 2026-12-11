import 'package:intl/intl.dart';
import 'package:kfusion/core/singbox/singbox_message.dart';
import 'package:kfusion/features/config_hub/singbox_render.dart';
import 'package:kfusion/l10n/intl/messages_all.dart';
import 'package:kfusion/l10n/l10n.dart';

export 'package:kfusion/core/singbox/singbox_message.dart';

int _intArg(Map<String, Object> args, String name) =>
    (args[name] as num?)?.toInt() ?? 0;

Object _arg(Map<String, Object> args, String name) => args[name] ?? '';

/// The attempted routes of a failed download, each rendered in the
/// reader's language and joined the way that language lists things.
String _routesText(AppLocalizations l10n, Map<String, Object> args) {
  final routes = args['routes'];
  if (routes is List) {
    final separator = (Intl.defaultLocale ?? '').startsWith('zh') ? '、' : ', ';
    return routes
        .map(
          (route) => singBoxMsgText(l10n, SingBoxMessage(route as SingBoxMsg)),
        )
        .join(separator);
  }
  return _arg(args, 'routes').toString();
}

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
    SingBoxMsg.stopUnconfirmed => l10n.singBoxStopUnconfirmed,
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
    SingBoxMsg.startExitedEarly => l10n.singBoxDetailStartExitedEarly(
      _intArg(args, 'code'),
    ),
    SingBoxMsg.startSlow => l10n.singBoxDetailStartSlow(
      _intArg(args, 'seconds'),
    ),
    SingBoxMsg.startChannelTimeout => l10n.singBoxDetailStartChannelTimeout(
      _intArg(args, 'seconds'),
    ),
    SingBoxMsg.switchPortNotReleased => l10n.singBoxDetailSwitchPortNotReleased(
      _intArg(args, 'port'),
    ),
    SingBoxMsg.downloadRouteDirect => l10n.singBoxDownloadRouteDirect,
    SingBoxMsg.downloadRouteSystemProxy => l10n.singBoxDownloadRouteSystemProxy,
    SingBoxMsg.downloadRouteAppProxy => l10n.singBoxDownloadRouteAppProxy,
    SingBoxMsg.downloadFailedAllRoutes => l10n.singBoxDownloadFailedAllRoutes(
      _routesText(l10n, args),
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

/// Renders a status line: its coded sentence, a crash's log tail (or
/// the no-log sentence) and its next step, then any coded suffix.
String singBoxStatusText(
  AppLocalizations l10n,
  SingBoxMessage? message, {
  SingBoxMessage? suffix,
}) {
  if (message == null) return '';
  var text = singBoxMsgText(l10n, message);
  if (message.code == SingBoxMsg.crashedExit) {
    final tail = message.rawTail.isNotEmpty
        ? message.rawTail
        : l10n.singBoxStatusCrashNoLog;
    text = '$text：$tail ${l10n.singBoxStatusCrashNextStep}';
  }
  if (suffix != null) text += singBoxMsgText(l10n, suffix);
  return text;
}

/// The ledger's canonical sentence for [item], in its source language.
Future<String> singBoxDegradationReasonSourceText(
  SingBoxDegradation item,
) async {
  final code = item.reasonCode;
  if (code == null) return item.reason;
  await initializeMessages('zh_CN');
  final l10n = AppLocalizations();
  final args = item.reasonArgs;
  return Intl.withLocale(
    'zh_CN',
    () => switch (code) {
      SingBoxDegradationReason.protocolNotInContract =>
        l10n.singBoxDegradationSourceProtocol(_arg(args, 'type')),
      SingBoxDegradationReason.wireguardMissingAddress =>
        l10n.singBoxDegradationSourceWireguard,
      SingBoxDegradationReason.groupTypeNotCarried =>
        l10n.singBoxDegradationSourceGroupType(_arg(args, 'type')),
      SingBoxDegradationReason.groupMemberCycle =>
        l10n.singBoxDegradationSourceGroupCycle,
      SingBoxDegradationReason.groupNestedTooDeep =>
        l10n.singBoxDegradationSourceGroupNested,
      SingBoxDegradationReason.rejectMemberDropped =>
        l10n.singBoxDegradationSourceReject,
      SingBoxDegradationReason.memberUnusable =>
        l10n.singBoxDegradationSourceMember(_arg(args, 'member')),
      SingBoxDegradationReason.groupAllMembersUnusable =>
        l10n.singBoxDegradationSourceGroupDropped,
      SingBoxDegradationReason.routingRulesReplaced =>
        l10n.singBoxDegradationSourceRouting(_intArg(args, 'count')),
      SingBoxDegradationReason.chainTargetUnusable =>
        l10n.singBoxDegradationSourceChain,
      SingBoxDegradationReason.groupDialerProxy =>
        l10n.singBoxDegradationSourceChainGroup,
    },
  );
}

/// Renders a structured detail line in [l10n]'s language.
String singBoxDetailText(AppLocalizations l10n, SingBoxDetail detail) {
  final parts = [
    for (final message in detail.messages) singBoxMsgText(l10n, message),
    if (detail.rawDetail.isNotEmpty) detail.rawDetail,
  ];
  return parts.join(detail.joiner);
}
