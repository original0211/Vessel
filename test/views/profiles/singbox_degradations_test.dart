import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kfusion/enum/enum.dart';
import 'package:kfusion/features/config_hub/config_hub.dart';
import 'package:kfusion/l10n/l10n.dart';
import 'package:kfusion/models/models.dart';
import 'package:kfusion/providers/providers.dart';
import 'package:kfusion/state.dart';
import 'package:kfusion/views/profiles/hara_profiles.dart';
import 'package:kfusion/views/profiles/singbox_degradations.dart';

import '../../helpers/test_app.dart';
import '../../helpers/test_profiles.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const alpha = Profile(
    id: 1,
    label: 'Alpha',
    type: ProfileType.file,
    autoUpdateDuration: Duration.zero,
  );
  const beta = Profile(
    id: 2,
    label: 'Beta',
    type: ProfileType.file,
    autoUpdateDuration: Duration.zero,
  );
  const gamma = Profile(
    id: 3,
    label: 'Gamma',
    type: ProfileType.file,
    autoUpdateDuration: Duration.zero,
  );

  const ledger = [
    SingBoxDegradation(
      kind: SingBoxDegradationKind.nodeProtocol,
      name: 'OVPN-1',
      reason: '协议 openvpn 不在 sing-box 渲染契约内',
      message: 'OVPN-1：协议 openvpn 不在 sing-box 渲染契约内',
    ),
    SingBoxDegradation(
      kind: SingBoxDegradationKind.groupType,
      name: 'FallbackG',
      reason: '组类型 fallback 未承接（契约只保留 select / url-test）',
      message: 'FallbackG：组类型 fallback 未承接',
    ),
    SingBoxDegradation(
      kind: SingBoxDegradationKind.routing,
      name: '订阅分流规则',
      reason: '共 3 条订阅规则未移植，由内置模板替代',
      message: '订阅分流规则：共 3 条订阅规则未移植，由内置模板替代',
    ),
    SingBoxDegradation(
      kind: SingBoxDegradationKind.nodeUnusable,
      name: 'WG-1',
      reason: 'wireguard 节点缺少本地地址（ip/ipv6）',
      message: 'WG-1：wireguard 节点缺少本地地址（ip/ipv6）',
    ),
  ];

  ProviderContainer makeContainer() {
    final container = ProviderContainer(
      overrides: [
        profilesProvider.overrideWith(
          () => TestProfiles(const [alpha, beta, gamma]),
        ),
        currentProfileIdProvider.overrideWithBuild((_, _) => 1),
        profileDegradationsProvider.overrideWith(
          (ref, id) async => switch (id) {
            1 => ledger,
            3 => null,
            _ => const <SingBoxDegradation>[],
          },
        ),
      ],
    );
    addTearDown(container.dispose);
    globalState.container = container;
    container
        .read(viewSizeProvider.notifier)
        .update((_) => const Size(412, 800));
    return container;
  }

  Future<void> pumpPage(WidgetTester tester, Widget child) async {
    tester.view.physicalSize = const Size(412, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final container = makeContainer();
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: TestApp(child: child),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('the row entry shows the count only where degradations exist', (
    tester,
  ) async {
    await pumpPage(tester, const HaraProfilesView());
    expect(find.text('4 sing-box degradations'), findsOneWidget);
    expect(find.text('0 sing-box degradations'), findsNothing);
  });

  testWidgets('tapping the entry opens the named, grouped list', (
    tester,
  ) async {
    await pumpPage(tester, const HaraProfilesView());
    await tester.tap(find.text('4 sing-box degradations'));
    await tester.pumpAndSettle();
    expect(find.byType(SingBoxDegradationsView), findsOneWidget);
    expect(find.text('Node protocols'), findsOneWidget);
    expect(find.text('OVPN-1'), findsOneWidget);
    expect(
      find.text(
        'Protocol openvpn is not supported by sing-box. To make this take effect, please switch to the mihomo core.',
      ),
      findsOneWidget,
    );
    expect(find.text('Group types'), findsOneWidget);
    expect(find.text('FallbackG'), findsOneWidget);
    expect(find.text('Routing'), findsOneWidget);
    expect(
      find.text(
        '3 subscription rules were not carried over; '
        'the built-in template applies. To use the subscription rules, '
        'please switch to the mihomo core or adjust the routing template.',
      ),
      findsOneWidget,
    );
    expect(find.text('Other'), findsOneWidget);
    expect(find.text('WG-1'), findsOneWidget);
    expect(
      find.text(
        'Missing a field sing-box requires (the WireGuard local address). '
        'Please add the WireGuard local address and import again.',
      ),
      findsOneWidget,
    );
  });

  testWidgets('a profile without degradations reads as fully carried', (
    tester,
  ) async {
    await pumpPage(tester, const SingBoxDegradationsView(profile: beta));
    expect(find.text('Everything is carried over to sing-box'), findsOneWidget);
    expect(find.text('Beta'), findsOneWidget);
  });

  testWidgets('a native profile reads as not-applicable, never as carried', (
    tester,
  ) async {
    await pumpPage(tester, const SingBoxDegradationsView(profile: gamma));
    expect(
      find.text(
        'Native sing-box config, used as-is: nothing is translated, '
        'so no degradation list applies',
      ),
      findsOneWidget,
    );
    expect(find.text('Everything is carried over to sing-box'), findsNothing);
    expect(find.text('Gamma'), findsOneWidget);
  });

  testWidgets('the import summary names the count and can open the list', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(412, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    Future<bool?>? summary;
    await tester.pumpWidget(
      TestApp(
        child: Builder(
          builder: (context) => TextButton(
            onPressed: () {
              summary = showSingBoxImportSummary(context, 4);
            },
            child: const Text('go'),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('go'));
    await tester.pumpAndSettle();
    expect(find.text('Imported, with sing-box degradations'), findsOneWidget);
    expect(
      find.textContaining('4 items in this profile are degraded'),
      findsOneWidget,
    );
    await tester.tap(find.text('View list'));
    await tester.pumpAndSettle();
    expect(await summary, isTrue);
  });

  group('reason presentation', () {
    late AppLocalizations zh;

    setUpAll(() async {
      zh = await AppLocalizations.load(const Locale('zh_CN'));
    });

    SingBoxDegradation item({
      SingBoxDegradationKind kind = SingBoxDegradationKind.groupNested,
      String name = 'G',
      String reason = '',
      SingBoxDegradationReason? reasonCode,
      Map<String, Object> reasonArgs = const {},
    }) {
      return SingBoxDegradation(
        kind: kind,
        name: name,
        reason: reason,
        message: '',
        reasonCode: reasonCode,
        reasonArgs: reasonArgs,
      );
    }

    test(
      'a coded cycle renders the cycle sentence in both languages',
      () async {
        final coded = item(
          reasonCode: SingBoxDegradationReason.groupMemberCycle,
        );
        expect(
          localizedSingBoxDegradationReason(zh, coded),
          '组成员引用成环，整组未承接。请修正组成员引用后重新导入，或改用 mihomo 核心。',
        );
        // Rendering follows the loaded locale; English needs its own load.
        final enLoaded = await AppLocalizations.load(const Locale('en'));
        expect(
          localizedSingBoxDegradationReason(enLoaded, coded),
          contains('reference cycle'),
        );
        await AppLocalizations.load(const Locale('zh_CN'));
      },
    );

    test('a v1.4.5 cycle sentence reaches the same presentation', () {
      final legacy = item(reason: '组成员引用成环，整组未承接');
      expect(
        localizedSingBoxDegradationReason(zh, legacy),
        localizedSingBoxDegradationReason(
          zh,
          item(reasonCode: SingBoxDegradationReason.groupMemberCycle),
        ),
      );
      final nested = item(reason: '组成员嵌套超过一层，整组未承接');
      expect(
        localizedSingBoxDegradationReason(zh, nested),
        '成员包含其他组，嵌套组未承接。请把嵌套组展开为节点后重新导入，或改用 mihomo 核心。',
      );
    });

    test('no English rendering of any reason code carries Han', () async {
      final han = RegExp(r'[一-鿿]');
      final enLoaded = await AppLocalizations.load(const Locale('en'));
      for (final code in SingBoxDegradationReason.values) {
        final coded = item(
          reasonCode: code,
          reasonArgs: const {'type': 'openvpn', 'member': 'OVPN', 'count': 3},
        );
        expect(
          han.hasMatch(localizedSingBoxDegradationReason(enLoaded, coded)),
          isFalse,
          reason: '$code',
        );
      }
      await AppLocalizations.load(const Locale('zh_CN'));
    });

    test(
      'a coded routing entry renders its count and localized title',
      () async {
        final coded = item(
          kind: SingBoxDegradationKind.routing,
          name: '',
          reasonCode: SingBoxDegradationReason.routingRulesReplaced,
          reasonArgs: const {'count': 3},
        );
        expect(
          localizedSingBoxDegradationReason(zh, coded),
          '3 条订阅分流规则未移植，由内置模板替代。如需订阅分流规则生效，请改用 mihomo 核心，或在路由模板中调整。',
        );
        expect(singBoxDegradationItemName(zh, coded), '订阅分流规则');
        final enLoaded = await AppLocalizations.load(const Locale('en'));
        expect(
          singBoxDegradationItemName(enLoaded, coded),
          'Subscription routing rules',
        );
        await AppLocalizations.load(const Locale('zh_CN'));
      },
    );
  });
}
