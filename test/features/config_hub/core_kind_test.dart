import 'package:flutter_test/flutter_test.dart';
import 'package:kfusion/common/preferences.dart';
import 'package:kfusion/features/config_hub/core_kind.dart';

import '../../helpers/preferences.dart';

void main() {
  test('core kind store defaults to mihomo and roundtrips', () async {
    await mockPreferences();
    final preferences = Preferences();
    expect(await preferences.getCoreKindMap(), isEmpty);
    expect(await preferences.getActiveCoreKind(), 'mihomo');
    await preferences.setCoreKindMap({7: 'singbox', 9: 'mihomo'});
    final kinds = await preferences.getCoreKindMap();
    expect(kinds[7], 'singbox');
    expect(kinds[9], 'mihomo');
    await preferences.setActiveCoreKind('singbox');
    expect(await preferences.getActiveCoreKind(), 'singbox');
    expect(CoreKind.fromValue('singbox'), CoreKind.singbox);
    expect(CoreKind.singbox.value, 'singbox');
    expect(CoreKind.mihomo.value, 'mihomo');
  });

  group('coreToggleAction', () {
    test('idle connect starts the selected core', () {
      expect(
        coreToggleAction(selected: CoreKind.singbox, running: null),
        CoreToggleAction.startSingBox,
      );
      expect(
        coreToggleAction(selected: CoreKind.mihomo, running: null),
        CoreToggleAction.startMihomo,
      );
    });

    test('disconnect stops the running core, not the selected one', () {
      expect(
        coreToggleAction(selected: CoreKind.singbox, running: CoreKind.singbox),
        CoreToggleAction.stopSingBox,
      );
      expect(
        coreToggleAction(selected: CoreKind.singbox, running: CoreKind.mihomo),
        CoreToggleAction.stopMihomo,
      );
      expect(
        coreToggleAction(selected: CoreKind.mihomo, running: CoreKind.mihomo),
        CoreToggleAction.stopMihomo,
      );
    });

    test('selection survives a sing-box connect and disconnect', () {
      var selected = CoreKind.singbox;
      CoreKind? running;
      expect(
        coreToggleAction(selected: selected, running: running),
        CoreToggleAction.startSingBox,
      );
      running = CoreKind.singbox;
      expect(
        coreToggleAction(selected: selected, running: running),
        CoreToggleAction.stopSingBox,
      );
      running = null;
      // Disconnecting rewrites nothing: the next connect is sing-box.
      expect(selected, CoreKind.singbox);
      expect(
        coreToggleAction(selected: selected, running: running),
        CoreToggleAction.startSingBox,
      );
      selected = CoreKind.mihomo;
      expect(
        coreToggleAction(selected: selected, running: running),
        CoreToggleAction.startMihomo,
      );
    });
  });

  test('sing-box tun defaults to off', () async {
    await mockPreferences();
    expect(await Preferences().getSingBoxTunEnabled(), isFalse);
    await Preferences().setSingBoxTunEnabled(true);
    expect(await Preferences().getSingBoxTunEnabled(), isTrue);
  });
}
