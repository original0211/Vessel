import 'package:flutter/foundation.dart';

/// A user-facing sing-box sentence, named so its producer never writes it.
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
  stopUnconfirmed,
  dropProtocols,
  dropNodesUnusable,
  dropGroupsDead,
  dropGroupTypes,
  dropRejectMembers,
  dropRules,
  dropOthers,
  startAlreadyRunning,
  startExitedEarly,
  startSlow,
  startChannelTimeout,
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
/// fills in — numbers, enum names and user data only.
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

/// A failure's detail line as structure: coded segments, then raw words.
class SingBoxDetail {
  const SingBoxDetail({
    this.messages = const [],
    this.rawDetail = '',
    this.joiner = '',
  });

  static const empty = SingBoxDetail();

  final List<SingBoxMessage> messages;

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
