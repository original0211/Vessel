import 'dart:convert';
import 'dart:io';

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
  SingBoxMsg.stopUnconfirmed: 'sing-box 未确认停止，仍在运行。再点一次断开重试。',
  SingBoxMsg.dropProtocols: '节点协议不受 sing-box 支持：openvpn ×2、tuic ×1',
  SingBoxMsg.dropNodesUnusable: '节点不可用 ×2',
  SingBoxMsg.dropGroupsDead: '分组无可用成员 ×2',
  SingBoxMsg.dropGroupTypes: '分组类型不受支持 ×2',
  SingBoxMsg.dropRejectMembers: 'REJECT 成员被跳过 ×2',
  SingBoxMsg.dropRules: '规则未翻译 ×2',
  SingBoxMsg.dropOthers: '其他未翻译项 ×2',
  SingBoxMsg.startAlreadyRunning: 'sing-box 已在运行。',
  SingBoxMsg.startExitedEarly: 'sing-box 启动后很快退出（退出码 3）。',
  SingBoxMsg.startSlow: 'sing-box 启动较慢，已超过 15 秒仍在等待就绪，请稍候；若长时间无响应，请查看日志。',
  SingBoxMsg.startChannelTimeout:
      'sing-box 进程仍在运行，但面板通道在 15 秒内未响应，已停止本次启动。请重试；若反复出现，请查看日志或改用 mihomo 核心。',
  SingBoxMsg.switchPortNotReleased: '旧核心未释放端口 7890，切换已中止。',
  SingBoxMsg.downloadRouteDirect: '直连',
  SingBoxMsg.downloadRouteSystemProxy: '系统代理',
  SingBoxMsg.downloadRouteAppProxy: '核心代理',
  SingBoxMsg.downloadFailedAllRoutes:
      '下载 sing-box 失败：已依次尝试direct, system proxy，均未成功。请检查网络后重试。',
  SingBoxMsg.downloadFailedHttp:
      '下载 sing-box 失败：服务器返回 503。请稍后重试；若持续失败，请检查网络后再次下载。',
  SingBoxMsg.downloadUnsupportedArch:
      '不支持的 Windows 架构：arm64。请改用与本机架构匹配的版本，或继续使用 mihomo 核心。',
  SingBoxMsg.downloadTimeout: '下载 sing-box 超时，请检查网络后重试。',
  SingBoxMsg.downloadFailedGeneric: '下载 sing-box 失败，请检查网络后重试。',
  SingBoxMsg.downloadChecksumMismatch: '下载的 sing-box 压缩包校验不符，已删除，请重试。',
  SingBoxMsg.downloadNoBinaryInArchive:
      '下载的 sing-box 压缩包里没有可用的 sing-box.exe。请重新下载；若仍失败，请按下载说明手动摆放 sing-box.exe。',
  SingBoxMsg.nativeInvalidJson:
      '配置不是合法的 JSON，无法按 sing-box 原生配置使用。请修正配置内容后重新导入，或改用 mihomo 核心。',
  SingBoxMsg.nativeTopNotObject:
      '配置顶层不是 JSON 对象，无法按 sing-box 原生配置使用。请把顶层改为 JSON 对象后重新导入，或改用 mihomo 核心。',
  SingBoxMsg.nativeMissingOutbounds:
      '配置缺少 outbounds，无法按 sing-box 原生配置使用。请补齐 outbounds 后重新导入，或改用 mihomo 核心。',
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
      'sing-box 意外退出（退出码 1）：last log line 请重新连接；若反复出现，请查看日志或改用 mihomo 核心。',
    );
    expect(
      singBoxStatusText(
        zh,
        const SingBoxMessage(SingBoxMsg.crashedExit, args: {'code': 1}),
      ),
      'sing-box 意外退出（退出码 1）：无日志 请重新连接；若反复出现，请查看日志或改用 mihomo 核心。',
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

  test(
    'every code carries a cause and a next step in all seven locales',
    () async {
      // Status and label codes state a fact; they carry no next step.
      const statusCodes = {
        SingBoxMsg.runningTun,
        SingBoxMsg.runningSystemProxy,
        SingBoxMsg.runningNativeTun,
        SingBoxMsg.runningNativeProxy,
        SingBoxMsg.runningRenderedTun,
        SingBoxMsg.runningRenderedProxy,
        SingBoxMsg.runningUntranslatedSuffix,
        SingBoxMsg.downloadRouteDirect,
        SingBoxMsg.downloadRouteSystemProxy,
        SingBoxMsg.downloadRouteAppProxy,
      };
      // Codes presented on their own: the sentence itself must say
      // what to do next.
      const ownNextStepCodes = {
        SingBoxMsg.crashedExit,
        SingBoxMsg.detailNativeForMihomo,
        SingBoxMsg.downloadFailedAllRoutes,
        SingBoxMsg.downloadFailedHttp,
        SingBoxMsg.downloadUnsupportedArch,
        SingBoxMsg.downloadTimeout,
        SingBoxMsg.downloadFailedGeneric,
        SingBoxMsg.downloadChecksumMismatch,
        SingBoxMsg.downloadNoBinaryInArchive,
        SingBoxMsg.nativeInvalidJson,
        SingBoxMsg.nativeTopNotObject,
        SingBoxMsg.nativeMissingOutbounds,
        SingBoxMsg.startSlow,
        SingBoxMsg.startChannelTimeout,
        SingBoxMsg.stopUnconfirmed,
      };
      // Detail codes render under a core-switch failure sentence,
      // which carries the next step; repeating it per segment would
      // double the guidance.
      const outerCoveredCodes = {
        SingBoxMsg.detailEmptyOrUnknownClash,
        SingBoxMsg.detailNativeNoClashApi,
        SingBoxMsg.detailNoUsableOutbound,
        SingBoxMsg.detailNoUsableOutboundSummary,
        SingBoxMsg.detailPanelUnresponsive,
        SingBoxMsg.detailMihomoStopFailed,
        SingBoxMsg.detailMihomoStopUnreleased,
        SingBoxMsg.dropProtocols,
        SingBoxMsg.dropNodesUnusable,
        SingBoxMsg.dropGroupsDead,
        SingBoxMsg.dropGroupTypes,
        SingBoxMsg.dropRejectMembers,
        SingBoxMsg.dropRules,
        SingBoxMsg.dropOthers,
        SingBoxMsg.startAlreadyRunning,
        SingBoxMsg.startExitedEarly,
        SingBoxMsg.switchPortNotReleased,
        SingBoxMsg.portBusyUnknown,
        SingBoxMsg.portBusyLeftoverSingBox,
        SingBoxMsg.portBusyOwnMihomo,
        SingBoxMsg.portBusyUnknownProgram,
        SingBoxMsg.portBusyNamedProgram,
      };
      expect(
        {...statusCodes, ...ownNextStepCodes, ...outerCoveredCodes},
        SingBoxMsg.values.toSet(),
        reason: 'every code is classified exactly once',
      );
      expect(
        statusCodes.length + ownNextStepCodes.length + outerCoveredCodes.length,
        SingBoxMsg.values.length,
      );

      final markers = <String, RegExp>{
        'zh_CN': RegExp('请|重试|检查|切换|查看|重新|改用|确认|手动|等待|关闭'),
        'en': RegExp(
          'please|retry|check|switch|view|again|manually|confirm|wait|close',
          caseSensitive: false,
        ),
        'ja': RegExp('ください|再試行|確認|切り替え|再接続|再度'),
        'ru': RegExp(
          'повторите|проверьте|переключитесь|снова|убедитесь|выберите|'
          'используйте|вставьте|добавьте|исправьте|разверните|измените|'
          'скачайте|переподключитесь|выделите|отсканируйте|введите|'
          'сделайте|переоткройте|продолжайте|настройте|вручную|запустите',
          caseSensitive: false,
        ),
        'fr': RegExp(
          'veuillez|réessayez|vérifiez|passez|à nouveau|assurez|'
          'choisissez|utilisez|collez|ajoutez|corrigez|changez|'
          'téléchargez|reconnectez|réduisez|scannez|saisissez|faites|'
          'rouvrez|continuez|ajustez|réimportez|réactivez|manuellement|'
          'démarrez',
          caseSensitive: false,
        ),
        'es': RegExp(
          'inténtalo|inténtelo|comprueba|cambia|vuelve|asegúrate|elige|'
          'usa|pega|añade|corrige|selecciona|escanea|introduce|haz|'
          'sigue|ajusta|activa|revisa|manualmente|inicia',
          caseSensitive: false,
        ),
        'ko': RegExp('하세요|다시|확인|전환|선택|사용|붙여넣|추가|수정|바꿔|스캔|입력|줄인|켜세요|계속|조정|가져오'),
      };

      List<String> outerSentences(AppLocalizations l) => [
        l.coreSwitchNoProfile,
        l.coreSwitchProfileUnreadable,
        l.coreSwitchNotRenderable('sing-box'),
        l.coreSwitchCheckUnresponsive,
        l.coreSwitchStopFailed,
        l.coreSwitchStartFailed('sing-box'),
        l.coreSwitchStartFailedRestored('sing-box', 'mihomo'),
        l.coreSwitchApplyFailed,
        l.coreSwitchApplyFailedRestored('mihomo'),
        l.coreSwitchBinaryUnavailable,
        l.coreSwitchAdminRequired,
        l.coreSwitchChannelUnavailable,
        l.coreSwitchPlatformUnsupported,
        l.coreSwitchRollbackFailed,
        l.coreSwitchFailed,
      ];

      for (final entry in markers.entries) {
        final locale = entry.key == 'zh_CN'
            ? const Locale('zh_CN')
            : Locale(entry.key);
        final l = await AppLocalizations.load(locale);
        final marker = entry.value;
        for (final code in ownNextStepCodes) {
          final text = code == SingBoxMsg.crashedExit
              ? singBoxStatusText(
                  l,
                  const SingBoxMessage(
                    SingBoxMsg.crashedExit,
                    args: {'code': 3},
                    rawTail: 'tail',
                  ),
                )
              : singBoxMsgText(l, _sample(code));
          final match = marker.firstMatch(text);
          expect(match, isNotNull, reason: '$code (${entry.key}): $text');
          expect(
            text.substring(0, match!.start).trim(),
            isNotEmpty,
            reason: '$code (${entry.key}) states a cause before the step',
          );
        }
        for (final code in outerCoveredCodes) {
          expect(
            singBoxMsgText(l, _sample(code)).trim(),
            isNotEmpty,
            reason: '$code (${entry.key}) states a cause',
          );
        }
        for (final sentence in outerSentences(l)) {
          expect(
            marker.hasMatch(sentence),
            isTrue,
            reason: 'outer sentence (${entry.key}): $sentence',
          );
        }
      }
      await AppLocalizations.load(const Locale('zh_CN'));
    },
  );

  test('sing-box placeholders agree across all seven locales', () {
    final placeholder = RegExp(r'\{(\w+)\}');
    Map<String, Set<String>> placeholdersOf(String locale) {
      final arb =
          jsonDecode(File('arb/intl_$locale.arb').readAsStringSync())
              as Map<String, dynamic>;
      return {
        for (final entry in arb.entries)
          if (entry.key.startsWith('singBox'))
            entry.key: placeholder
                .allMatches(entry.value as String)
                .map((m) => m.group(1)!)
                .toSet(),
      };
    }

    final reference = placeholdersOf('zh_CN');
    for (final locale in ['en', 'ja', 'ru', 'fr', 'es', 'ko']) {
      final other = placeholdersOf(locale);
      expect(other.keys.toSet(), reference.keys.toSet(), reason: locale);
      for (final key in reference.keys) {
        expect(other[key], reference[key], reason: '$key ($locale)');
      }
    }
  });
}
