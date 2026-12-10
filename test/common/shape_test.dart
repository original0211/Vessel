import 'package:kfusion/ui/ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

ShapeBorder? _shapeOf(WidgetTester tester, Finder button) => tester
    .widget<Material>(
      find.descendant(of: button, matching: find.byType(Material)).first,
    )
    .shape;

void main() {
  test('the v3.0 semantic tiers keep their platform values', () {
    expect(AppCorner.controlFor(TargetPlatform.windows), 6);
    expect(AppCorner.cardFor(TargetPlatform.windows), 8);
    expect(AppCorner.controlFor(TargetPlatform.macOS), 6);
    expect(AppCorner.cardFor(TargetPlatform.linux), 8);
    expect(AppCorner.controlFor(TargetPlatform.android), 8);
    expect(AppCorner.cardFor(TargetPlatform.android), 12);
    expect(AppCorner.none, 0);
    expect(AppShape.full.borderRadius, AppRadius.full);
  });

  testWidgets('buttons take the control corner, not the capsule', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: ThemeData(
          useMaterial3: true,
          platform: TargetPlatform.windows,
        ).withAppShapes,
        home: Scaffold(
          body: Column(
            children: [
              TextButton(onPressed: () {}, child: const Text('text')),
              OutlinedButton(onPressed: () {}, child: const Text('outlined')),
              ElevatedButton(onPressed: () {}, child: const Text('elevated')),
              IconButton(onPressed: () {}, icon: const Text('icon')),
              CommonMinFilledButtonTheme(
                child: FilledButton(
                  onPressed: () {},
                  child: const Text('filled'),
                ),
              ),
            ],
          ),
        ),
      ),
    );

    for (final type in [
      TextButton,
      OutlinedButton,
      ElevatedButton,
      FilledButton,
      IconButton,
    ]) {
      expect(
        _shapeOf(tester, find.byType(type)),
        isA<RoundedSuperellipseBorder>().having(
          (shape) => shape.borderRadius,
          'borderRadius',
          AppRadius.all(6),
        ),
        reason: '$type',
      );
    }
  });

  testWidgets('android buttons take the 8 dp control corner', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: ThemeData(
          useMaterial3: true,
          platform: TargetPlatform.android,
        ).withAppShapes,
        home: Scaffold(
          body: FilledButton(onPressed: () {}, child: const Text('filled')),
        ),
      ),
    );
    expect(
      _shapeOf(tester, find.byType(FilledButton)),
      isA<RoundedSuperellipseBorder>().having(
        (shape) => shape.borderRadius,
        'borderRadius',
        AppRadius.all(8),
      ),
    );
  });

  testWidgets('bar buttons and their shared fills take the control corner', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: ThemeData(
          useMaterial3: true,
          platform: TargetPlatform.windows,
        ).withAppShapes.withAppSurfaces,
        home: Scaffold(
          body: Column(
            children: [
              TonalButtonTheme(
                child: Row(
                  children: [
                    IconButton(onPressed: () {}, icon: const Text('icon')),
                    FilledButton(onPressed: () {}, child: const Text('action')),
                  ],
                ),
              ),
              TonalButtonGroup(
                children: [
                  IconButton(onPressed: () {}, icon: const Text('one')),
                  IconButton(onPressed: () {}, icon: const Text('two')),
                ],
              ),
              TonalButton(label: 'labelled', onPressed: () {}),
            ],
          ),
        ),
      ),
    );

    for (final type in [IconButton, FilledButton]) {
      expect(
        _shapeOf(tester, find.byType(type).first),
        isA<RoundedSuperellipseBorder>().having(
          (shape) => shape.borderRadius,
          'borderRadius',
          AppRadius.all(6),
        ),
        reason: '$type',
      );
    }
    for (final host in [TonalButtonGroup, TonalButton]) {
      final box = tester.widget<DecoratedBox>(
        find
            .descendant(
              of: find.byType(host),
              matching: find.byType(DecoratedBox),
            )
            .first,
      );
      final decoration = box.decoration as ShapeDecoration;
      expect(
        decoration.shape,
        isA<RoundedSuperellipseBorder>().having(
          (shape) => shape.borderRadius,
          'borderRadius',
          AppRadius.all(6),
        ),
        reason: '$host',
      );
    }
  });

  testWidgets('tooltips keep Material colours on a superellipse', (
    tester,
  ) async {
    Future<Decoration?> shownWith(ThemeData theme) async {
      final tooltip = GlobalKey<TooltipState>();
      await tester.pumpWidget(
        MaterialApp(
          theme: theme,
          home: Center(
            child: Tooltip(
              key: tooltip,
              message: 'tip',
              child: const Text('anchor'),
            ),
          ),
        ),
      );
      tooltip.currentState!.ensureTooltipVisible();
      await tester.pumpAndSettle();
      return tester
          .widget<Container>(
            find
                .ancestor(
                  of: find.text('tip'),
                  matching: find.byType(Container),
                )
                .first,
          )
          .decoration;
    }

    for (final brightness in Brightness.values) {
      final material = await shownWith(ThemeData(brightness: brightness));
      final app = await shownWith(
        ThemeData(
          brightness: brightness,
          platform: TargetPlatform.windows,
        ).withAppShapes,
      );
      expect(
        app,
        isA<ShapeDecoration>()
            .having((it) => it.shape, 'shape', AppShape.all(6))
            .having(
              (it) => it.color,
              'color',
              (material! as BoxDecoration).color,
            ),
        reason: '$brightness',
      );
    }
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 2));
  });
}
