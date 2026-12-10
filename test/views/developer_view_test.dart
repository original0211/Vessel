import 'package:kfusion/common/common.dart';
import 'package:kfusion/providers/action.dart';
import 'package:kfusion/providers/app.dart';
import 'package:kfusion/state.dart';
import 'package:kfusion/views/developer.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/test_app.dart';

class _FakeStoreAction extends StoreAction {
  var pruneCalls = 0;

  @override
  Future<int> shakingStore() async {
    pruneCalls++;
    return 3;
  }
}

ProviderContainer _containerFor(
  WidgetTester tester, {
  _FakeStoreAction? store,
}) {
  const size = Size(1400, 1000);
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);

  final container = ProviderContainer(
    overrides: [
      if (store != null) storeActionProvider.overrideWith(() => store),
    ],
  );
  addTearDown(container.dispose);
  globalState.container = container;
  container.read(viewSizeProvider.notifier).update((_) => size);
  return container;
}

Future<void> _pumpDeveloperView(
  WidgetTester tester,
  ProviderContainer container,
) async {
  await tester.pumpWidget(
    UncontrolledProviderScope(
      container: container,
      child: const TestApp(child: DeveloperView()),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  setUpAll(() {
    globalState.appEnv = 'dev';
  });

  testWidgets('shows no developer mode switch, only the actions', (
    tester,
  ) async {
    final container = _containerFor(tester);
    await _pumpDeveloperView(tester, container);

    expect(
      find.descendant(
        of: find.byType(ListView),
        matching: find.text(currentAppLocalizations.developerMode),
      ),
      findsNothing,
    );
    expect(find.text(currentAppLocalizations.clearData), findsOneWidget);
    expect(find.text(currentAppLocalizations.pruneCache), findsOneWidget);
    expect(tester.takeException(), null);
  });

  testWidgets('clear data asks for confirmation and aborts on cancel', (
    tester,
  ) async {
    final container = _containerFor(tester);
    await _pumpDeveloperView(tester, container);

    await tester.tap(find.text(currentAppLocalizations.clearData));
    await tester.pumpAndSettle();

    expect(find.text(currentAppLocalizations.confirmClearAllData), findsOne);

    await tester.tap(find.text(currentAppLocalizations.cancel));
    await tester.pumpAndSettle();

    expect(
      find.text(currentAppLocalizations.confirmClearAllData),
      findsNothing,
    );
    expect(tester.takeException(), null);
  });

  testWidgets('prune cache asks first and cancel prunes nothing', (
    tester,
  ) async {
    final store = _FakeStoreAction();
    final container = _containerFor(tester, store: store);
    await _pumpDeveloperView(tester, container);

    await tester.tap(find.text(currentAppLocalizations.pruneCache));
    await tester.pumpAndSettle();
    expect(find.text(currentAppLocalizations.pruneCacheTip), findsOne);

    await tester.tap(find.text(currentAppLocalizations.cancel));
    await tester.pumpAndSettle();

    expect(store.pruneCalls, 0);
    expect(tester.takeException(), null);
  });

  testWidgets('prune cache runs once confirmed', (tester) async {
    final store = _FakeStoreAction();
    final container = _containerFor(tester, store: store);
    await _pumpDeveloperView(tester, container);

    await tester.tap(find.text(currentAppLocalizations.pruneCache));
    await tester.pumpAndSettle();
    // The row and the confirm button share the label; the dialog's is last.
    await tester.tap(find.text(currentAppLocalizations.pruneCache).last);
    await tester.pumpAndSettle();

    expect(store.pruneCalls, 1);
    expect(tester.takeException(), null);
  });
}
