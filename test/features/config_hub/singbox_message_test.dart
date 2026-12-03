import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kfusion/features/config_hub/singbox_message.dart';
import 'package:kfusion/features/config_hub/singbox_render.dart';
import 'package:kfusion/l10n/l10n.dart';

/// One sample message per code, carrying every argument its template
/// names, so a code added without a rendering branch or a locale key
/// fails here instead of reaching a reader.
SingBoxMessage _sample(SingBoxMsg code) {
  return SingBoxMessage(
    code,
    args: const {
      'port': 7890,
      'pid': 4242,
      'code': 3,
      'count': 2,
      'seconds': 15,
      'statusCode': 503,
      'arch': 'arm64',
      'name': 'other.exe',
      'entries': 'openvpn ×2、tuic ×1',
      'routes': 'direct, system proxy',
    },
  );
}

/// The Chinese renderings, pinned to the sentences the sing-box layer
/// used to write inline: the coded path must read exactly as before.
const _zhSentences = <SingBoxMsg, String>{
  SingBoxMsg.runningTun: 'sing-box 运行中（Android TUN）',
  SingBoxMsg.runningSystemProxy: 'sing-box 运行中，系统代理 127.0.0.1:7890',
  SingBoxMsg.runningNativeTun:
      'sing-box 运行中（Android TUN，原生配置直通，面板 127.0.0.1:7890）',
  SingBoxMsg.runningNativeProxy: 'sing-box 运行中，系统代理 127.0.0.1:7890（原生配置直通）',
  SingBoxMsg.runningRenderedTun: 'sing-box 运行中（Android TUN，面板 127.0.0.1:7890）',
  SingBoxMsg.runningRenderedProxy: 'sing-box 运行中，系统代理 127.0.0.1:7890',
  SingBoxMsg.runningUntranslatedSuffix: '（2 条规则或节点未翻译，见导出说明）',
  SingBoxMsg.crashedExit: 'sing-box 意外退出（退出码 3）',
  SingBoxMsg.detailEmptyOrUnknownClash: '配置内容为空或不是可识别的 Clash 配置',
  SingBoxMsg.detailNativeForMihomo:
      '该配置是 sing-box 原生配置，mihomo 无法使用，请切换到 sing-box 核心',
  SingBoxMsg.detailNativeNoClashApi:
      '原生配置未声明 clash_api（experimental.clash_api），Vessel 无法接管其面板',
  SingBoxMsg.detailNoUsableOutbound:
      '没有可供 sing-box 使用的代理出站，配置中仅有 direct/block 出站',
  SingBoxMsg.detailNoUsableOutboundSummary: '没有可用的代理出站',
  SingBoxMsg.detailPanelUnresponsive: 'sing-box 已启动，但面板接口未响应',
  SingBoxMsg.detailMihomoStopFailed: 'mihomo 未能停止，sing-box 未启动，避免双核心同时运行。',
  SingBoxMsg.detailMihomoStopUnreleased:
      'mihomo 已应答停止，但运行状态或端口尚未释放，sing-box 未启动。',
  SingBoxMsg.dropProtocols: '节点协议不受 sing-box 支持：openvpn ×2、tuic ×1',
  SingBoxMsg.dropNodesUnusable: '节点不可用 ×2',
  SingBoxMsg.dropGroupsDead: '分组无可用成员 ×2',
  SingBoxMsg.dropGroupTypes: '分组类型不受支持 ×2',
  SingBoxMsg.dropRejectMembers: 'REJECT 成员被跳过 ×2',
  SingBoxMsg.dropRules: '规则未翻译 ×2',
  SingBoxMsg.dropOthers: '其他未翻译项 ×2',
  SingBoxMsg.startAlreadyRunning: 'sing-box 已在运行。',
  SingBoxMsg.startExitedEarly: 'sing-box 启动后很快退出。',
  SingBoxMsg.startNotReady: 'sing-box 未能在 15 秒内就绪。',
  SingBoxMsg.switchPortNotReleased: '旧核心未释放端口 7890，切换已中止。',
  SingBoxMsg.downloadRouteDirect: '直连',
  SingBoxMsg.downloadRouteSystemProxy: '系统代理',
  SingBoxMsg.downloadRouteAppProxy: '核心代理',
  SingBoxMsg.downloadFailedAllRoutes:
      '下载 sing-box 失败：已依次尝试direct, system proxy，均未成功。请检查网络后重试。',
  SingBoxMsg.downloadFailedHttp: '下载 sing-box 失败：服务器返回 503。',
  SingBoxMsg.downloadUnsupportedArch: '不支持的 Windows 架构：arm64。',
  SingBoxMsg.downloadTimeout: '下载 sing-box 超时，请检查网络后重试。',
  SingBoxMsg.downloadFailedGeneric: '下载 sing-box 失败，请检查网络后重试。',
  SingBoxMsg.downloadChecksumMismatch: '下载的 sing-box 压缩包校验不符，已删除，请重试。',
  SingBoxMsg.downloadNoBinaryInArchive: '下载的 sing-box 压缩包里没有可用的 sing-box.exe。',
  SingBoxMsg.nativeInvalidJson: '配置不是合法的 JSON，无法按 sing-box 原生配置使用',
  SingBoxMsg.nativeTopNotObject: '配置顶层不是 JSON 对象，无法按 sing-box 原生配置使用',
  SingBoxMsg.nativeMissingOutbounds: '配置缺少 outbounds，无法按 sing-box 原生配置使用',
  SingBoxMsg.portBusyUnknown: '端口 7890 仍被其他程序占用（未能判定属主），sing-box 未启动',
  SingBoxMsg.portBusyLeftoverSingBox:
      '端口 7890 仍被上次运行遗留的 sing-box（PID 4242）占用，sing-box 未启动',
  SingBoxMsg.portBusyOwnMihomo:
      '端口 7890 仍被本应用 mihomo 核心进程（PID 4242）占用，sing-box 未启动',
  SingBoxMsg.portBusyUnknownProgram: '端口 7890 仍被未知程序（PID 4242）占用，sing-box 未启动',
  SingBoxMsg.portBusyNamedProgram:
      '端口 7890 仍被 other.exe（PID 4242）占用，sing-box 未启动',
};

void main() {
  late AppLocalizations en;
  late AppLocalizations zh;

  setUpAll(() async {
    en = await AppLocalizations.load(const Locale('en'));
    zh = await AppLocalizations.load(const Locale('zh_CN'));
  });

  test('every code renders a sentence in English and Chinese', () {
    for (final code in SingBoxMsg.values) {
      final message = _sample(code);
      expect(singBoxMsgText(en, message), isNotEmpty, reason: '$code (en)');
      expect(singBoxMsgText(zh, message), isNotEmpty, reason: '$code (zh)');
    }
  });

  test('the Chinese rendering keeps the original sentences word for word', () {
    expect(_zhSentences.keys.toSet(), SingBoxMsg.values.toSet());
    for (final entry in _zhSentences.entries) {
      expect(
        singBoxMsgText(zh, _sample(entry.key)),
        entry.value,
        reason: '${entry.key}',
      );
    }
  });

  test('no English rendering of any code carries a Han character', () async {
    final han = RegExp(r'[一-鿿]');
    // Rendering follows the loaded locale; English needs its own load.
    final enLoaded = await AppLocalizations.load(const Locale('en'));
    for (final code in SingBoxMsg.values) {
      final sample = SingBoxMessage(
        code,
        args: const {
          'port': 7890,
          'pid': 4242,
          'code': 3,
          'count': 2,
          'seconds': 15,
          'statusCode': 503,
          'arch': 'arm64',
          'name': 'other.exe',
          'entries': 'openvpn x2, tuic x1',
          'routes': 'direct, system proxy',
        },
      );
      expect(
        han.hasMatch(singBoxMsgText(enLoaded, sample)),
        isFalse,
        reason: '$code',
      );
    }
    await AppLocalizations.load(const Locale('zh_CN'));
  });

  test(
    'the ledger source text keeps the original templates word for word',
    () async {
      const expected = <SingBoxDegradationReason, String>{
        SingBoxDegradationReason.protocolNotInContract:
            '协议 openvpn 不在 sing-box 渲染契约内',
        SingBoxDegradationReason.wireguardMissingAddress:
            'wireguard 节点缺少本地地址（ip/ipv6）',
        SingBoxDegradationReason.groupTypeNotCarried:
            '组类型 openvpn 未承接（契约只保留 select / url-test）',
        SingBoxDegradationReason.groupMemberCycle: '组成员引用成环，整组未承接',
        SingBoxDegradationReason.groupNestedTooDeep: '组成员嵌套超过一层，整组未承接',
        SingBoxDegradationReason.rejectMemberDropped:
            'REJECT 成员在 sing-box 1.13+ 无对应出站，已剪除',
        SingBoxDegradationReason.memberUnusable: '成员 OVPN 在 sing-box 下不可用，已剪除',
        SingBoxDegradationReason.groupAllMembersUnusable: '组内成员全部不可用',
        SingBoxDegradationReason.routingRulesReplaced: '共 3 条订阅规则未移植，由内置模板替代',
        SingBoxDegradationReason.chainTargetUnusable:
            '链式前置目标在 sing-box 下不可用，未写 detour',
        SingBoxDegradationReason.groupDialerProxy:
            '组级 dialer-proxy 在 sing-box 无对应字段',
      };
      expect(expected.keys.toSet(), SingBoxDegradationReason.values.toSet());
      for (final entry in expected.entries) {
        final item = SingBoxDegradation(
          kind: SingBoxDegradationKind.groupMember,
          name: 'G',
          reason: '',
          message: '',
          reasonCode: entry.key,
          reasonArgs: const {'type': 'openvpn', 'member': 'OVPN', 'count': 3},
        );
        expect(
          await singBoxDegradationReasonSourceText(item),
          entry.value,
          reason: '${entry.key}',
        );
      }
    },
  );

  test(
    'an all-routes failure lists the attempted routes per language',
    () async {
      const message = SingBoxMessage(
        SingBoxMsg.downloadFailedAllRoutes,
        args: {
          'routes': [
            SingBoxMsg.downloadRouteSystemProxy,
            SingBoxMsg.downloadRouteDirect,
          ],
        },
      );
      expect(
        singBoxMsgText(zh, message),
        '下载 sing-box 失败：已依次尝试系统代理、直连，均未成功。请检查网络后重试。',
      );
      // English rendering needs its own load; setup leaves Chinese loaded.
      final enLoaded = await AppLocalizations.load(const Locale('en'));
      expect(
        singBoxMsgText(enLoaded, message),
        contains('System proxy, Direct'),
      );
      await AppLocalizations.load(const Locale('zh_CN'));
    },
  );

  test('a status line renders its sentence, suffix and crash tail', () {
    expect(singBoxStatusText(zh, null), '');
    expect(
      singBoxStatusText(
        zh,
        const SingBoxMessage(
          SingBoxMsg.runningRenderedProxy,
          args: {'port': 7890},
        ),
        suffix: const SingBoxMessage(
          SingBoxMsg.runningUntranslatedSuffix,
          args: {'count': 3},
        ),
      ),
      'sing-box 运行中，系统代理 127.0.0.1:7890（3 条规则或节点未翻译，见导出说明）',
    );
    expect(
      singBoxStatusText(
        zh,
        const SingBoxMessage(
          SingBoxMsg.crashedExit,
          args: {'code': 1},
          rawTail: 'last log line',
        ),
      ),
      'sing-box 意外退出（退出码 1）：last log line',
    );
    expect(
      singBoxStatusText(
        zh,
        const SingBoxMessage(SingBoxMsg.crashedExit, args: {'code': 1}),
      ),
      'sing-box 意外退出（退出码 1）：无日志',
    );
  });

  test('the unknown-code sentence names the code it could not render', () {
    expect(en.singBoxMsgUnknown('leftoverCode'), contains('leftoverCode'));
    expect(zh.singBoxMsgUnknown('leftoverCode'), contains('leftoverCode'));
  });

  test('a detail renders its segments, then the raw words, joined its way', () {
    final detail = SingBoxDetail(
      messages: [
        _sample(SingBoxMsg.detailNoUsableOutboundSummary),
        _sample(SingBoxMsg.dropRules),
      ],
      rawDetail: 'kernel said no',
      joiner: '；',
    );
    expect(singBoxDetailText(zh, detail), '没有可用的代理出站；规则未翻译 ×2；kernel said no');
    expect(singBoxDetailText(en, SingBoxDetail.empty), isEmpty);
    expect(SingBoxDetail.empty.isEmpty, isTrue);
    expect(detail.isEmpty, isFalse);
  });

  test('messages and details compare by value', () {
    expect(_sample(SingBoxMsg.dropRules), _sample(SingBoxMsg.dropRules));
    expect(
      _sample(SingBoxMsg.dropRules) ==
          const SingBoxMessage(SingBoxMsg.dropRules),
      isFalse,
    );
    expect(
      const SingBoxDetail(rawDetail: 'x'),
      const SingBoxDetail(rawDetail: 'x'),
    );
    expect(
      const SingBoxDetail(rawDetail: 'x') ==
          const SingBoxDetail(rawDetail: 'y'),
      isFalse,
    );
  });
}
