import 'package:kfusion/ui/icons/icons.dart';
import 'package:kfusion/ui/ui.dart';
import 'package:kfusion/widgets/hara_rows.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../helpers/test_app.dart';

// Design system v3.0 touch targets: 48 dp on touch platforms, 32 dp on
// desktop. Named exemptions, not covered here: the window caption
// buttons (OS chrome convention, desktop-only) and non-action labels
// that only carry a tooltip (ExpireChip).
Widget _app(TargetPlatform platform, Widget child) => MaterialApp(
  theme: ThemeData(
    useMaterial3: true,
    platform: platform,
  ).withAppShapes.withAppSurfaces,
  builder: (context, child) => wrapAppScopes(context, child!),
  home: Scaffold(body: Center(child: child)),
);

void _expectFloor(WidgetTester tester, Finder finder, double floor) {
  final size = tester.getSize(finder);
  expect(size.width, greaterThanOrEqualTo(floor), reason: '$finder width');
  expect(size.height, greaterThanOrEqualTo(floor), reason: '$finder height');
}

void main() {
  test('the v3.0 tap-target floor keeps its platform values', () {
    expect(AppTapTarget.minFor(TargetPlatform.android), 48);
    expect(AppTapTarget.minFor(TargetPlatform.iOS), 48);
    expect(AppTapTarget.minFor(TargetPlatform.windows), 32);
    expect(AppTapTarget.minFor(TargetPlatform.macOS), 32);
    expect(AppTapTarget.minFor(TargetPlatform.linux), 32);
  });

  for (final (platform, floor) in [
    (TargetPlatform.android, 48.0),
    (TargetPlatform.windows, 32.0),
  ]) {
    group('$platform', () {
      testWidgets('tonal icon buttons meet the floor at every tier', (
        tester,
      ) async {
        await tester.pumpWidget(
          _app(
            platform,
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                for (final size in TonalButtonSize.values)
                  TonalButtonTheme(
                    size: size,
                    child: IconButton(onPressed: () {}, icon: const Text('i')),
                  ),
              ],
            ),
          ),
        );
        for (final button in find.byType(IconButton).evaluate()) {
          _expectFloor(tester, find.byWidget(button.widget), floor);
        }
      });

      testWidgets('labelled tonal buttons meet the floor', (tester) async {
        await tester.pumpWidget(
          _app(
            platform,
            TonalButton(
              size: TonalButtonSize.compact,
              label: 'Go',
              onPressed: () {},
            ),
          ),
        );
        _expectFloor(tester, find.byType(FilledButton), floor);
      });

      testWidgets('common-min buttons meet the floor', (tester) async {
        await tester.pumpWidget(
          _app(
            platform,
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                CommonMinIconButtonTheme(
                  child: IconButton(onPressed: () {}, icon: const Text('i')),
                ),
                CommonMinFilledButtonTheme(
                  child: FilledButton(
                    onPressed: () {},
                    child: const Text('Go'),
                  ),
                ),
              ],
            ),
          ),
        );
        _expectFloor(tester, find.byType(IconButton), floor);
        _expectFloor(tester, find.byType(FilledButton), floor);
      });

      testWidgets('the nav bar item hit fills the bar height', (tester) async {
        var selected = -1;
        await tester.pumpWidget(
          _app(
            platform,
            SizedBox(
              width: 360,
              child: HaraNavBar(
                items: const [
                  HaraNavItem(label: 'Home'),
                  HaraNavItem(label: 'Nodes'),
                ],
                selectedIndex: 0,
                onSelected: (index) => selected = index,
              ),
            ),
          ),
        );
        final ink = find.byType(InkWell).last;
        expect(
          tester.getSize(ink).height,
          HaraSpace.navHeight - HaraSpace.hairline,
        );
        // A tap near the foot of the bar, far below the label, still hits.
        final rect = tester.getRect(ink);
        await tester.tapAt(Offset(rect.center.dx, rect.bottom - 2));
        expect(selected, 1);
      });

      testWidgets('a pressable tonal chip meets the floor', (tester) async {
        await tester.pumpWidget(
          _app(
            platform,
            TonalChip(
              label: 'Go',
              color: Colors.grey,
              foregroundColor: Colors.black,
              onPressed: () {},
            ),
          ),
        );
        _expectFloor(tester, find.byType(InkWell), floor);
      });

      testWidgets('segmented segments meet the floor', (tester) async {
        await tester.pumpWidget(
          _app(
            platform,
            SizedBox(
              width: 320,
              child: SegmentedControl<int>(
                segments: const [(0, 'One'), (1, 'Two')],
                value: 0,
                onChanged: (_) {},
              ),
            ),
          ),
        );
        for (final ink in find.byType(InkWell).evaluate()) {
          expect(
            tester.getSize(find.byWidget(ink.widget)).height,
            greaterThanOrEqualTo(floor),
          );
        }
      });

      testWidgets('hara rows meet the floor', (tester) async {
        await tester.pumpWidget(
          _app(
            platform,
            SizedBox(
              width: 360,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  HaraRow(onTap: () {}, child: const Text('Row')),
                  HaraAddRow(label: 'Add', onTap: () {}),
                ],
              ),
            ),
          ),
        );
        for (final ink in find.byType(InkWell).evaluate()) {
          expect(
            tester.getSize(find.byWidget(ink.widget)).height,
            greaterThanOrEqualTo(floor),
          );
        }
      });

      testWidgets('MinTapTarget grows a small control to the floor', (
        tester,
      ) async {
        var taps = 0;
        await tester.pumpWidget(
          _app(
            platform,
            InkWell(
              onTap: () => taps++,
              child: const MinTapTarget(child: Text('Go')),
            ),
          ),
        );
        _expectFloor(tester, find.byType(InkWell), floor);
        final rect = tester.getRect(find.byType(InkWell));
        await tester.tapAt(Offset(rect.left + 1, rect.top + 1));
        expect(taps, 1);
      });
    });
  }

  testWidgets('the chip delete hit overflows the pill on android', (
    tester,
  ) async {
    var deleted = 0;
    await tester.pumpWidget(
      _app(
        TargetPlatform.android,
        CommonChip(label: 'draft', onDeleted: () => deleted++),
      ),
    );
    // The pill visual stays small inside a floor-height layout; the
    // delete hit reaches the floor around the glyph.
    expect(tester.getSize(find.byType(CommonChip)).height, 48);
    expect(
      tester
          .getSize(
            find
                .descendant(
                  of: find.byType(CommonChip),
                  matching: find.byType(Material),
                )
                .first,
          )
          .height,
      lessThan(48),
    );
    final glyph = tester.getRect(find.byType(GlyphIcon));
    await tester.tapAt(Offset(glyph.center.dx, glyph.center.dy - 20));
    expect(deleted, 1);
  });
}
