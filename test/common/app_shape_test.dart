import 'package:kfusion/ui/hara.dart';
import 'package:kfusion/ui/shape.dart';
import 'package:kfusion/ui/surface.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  group('AppCorner.fit', () {
    test('takes the largest tier a third of the side can hold', () {
      final desktop = <double, double>{
        24: 8,
        23.9: 6,
        18: 6,
        17.9: AppCorner.none,
        0: AppCorner.none,
      };
      for (final entry in desktop.entries) {
        expect(
          AppCorner.fit(entry.key, TargetPlatform.windows),
          entry.value,
          reason: 'desktop side ${entry.key}',
        );
      }
      final touch = <double, double>{
        36: 12,
        35.9: 8,
        24: 8,
        23.9: AppCorner.none,
      };
      for (final entry in touch.entries) {
        expect(
          AppCorner.fit(entry.key, TargetPlatform.android),
          entry.value,
          reason: 'touch side ${entry.key}',
        );
      }
    });

    test('never steps down as the side grows', () {
      for (final platform in TargetPlatform.values) {
        var previous = AppCorner.fit(0, platform);
        for (var side = 0.0; side <= 120; side += 0.5) {
          final corner = AppCorner.fit(side, platform);
          expect(corner, greaterThanOrEqualTo(previous), reason: 'side $side');
          previous = corner;
        }
        expect(previous, AppCorner.cardFor(platform));
      }
    });
  });

  group('radius and shape factories', () {
    test('all rounds every corner by the given value', () {
      expect(AppRadius.all(10), BorderRadius.circular(10));
      expect(AppShape.all(10).borderRadius, BorderRadius.circular(10));
    });

    test('top rounds only the top corners', () {
      final resolved = AppRadius.top(10).resolve(TextDirection.ltr);
      expect(resolved.topLeft, const Radius.circular(10));
      expect(resolved.topRight, const Radius.circular(10));
      expect(resolved.bottomLeft, Radius.zero);
      expect(resolved.bottomRight, Radius.zero);
      expect(AppShape.top(10).borderRadius, AppRadius.top(10));
    });

    test('vertical rounds each end by its own value', () {
      final resolved = AppRadius.vertical(
        top: 8,
        bottom: 4,
      ).resolve(TextDirection.ltr);
      expect(resolved.topLeft, const Radius.circular(8));
      expect(resolved.bottomLeft, const Radius.circular(4));
      expect(
        AppShape.vertical(top: 8, bottom: 4).borderRadius,
        AppRadius.vertical(top: 8, bottom: 4),
      );
    });

    test('of keeps the radius it is given', () {
      const radius = BorderRadius.all(Radius.circular(7));
      expect(AppShape.of(radius).borderRadius, radius);
    });

    test('the input border defaults to the desktop control radius', () {
      const input = AppInputBorder();
      expect(input.borderRadius, AppRadius.all(6));
      expect(input.gapPadding, 4.0);
    });
  });

  group('AppInputBorder', () {
    test('its dimensions are the side width on every edge', () {
      expect(const AppInputBorder().dimensions, const EdgeInsets.all(1));
      const wide = AppInputBorder(borderSide: BorderSide(width: 3));
      expect(wide.dimensions, const EdgeInsets.all(3));
      expect(wide.isOutline, isTrue);
    });

    test('copyWith replaces only the named fields', () {
      const base = AppInputBorder();
      final changed = base.copyWith(gapPadding: 9);
      expect(changed.gapPadding, 9);
      expect(changed.borderSide, base.borderSide);
      expect(changed.borderRadius, base.borderRadius);
      expect(base.copyWith(), base);
    });

    test('scale multiplies the side, the radius and the gap', () {
      const base = AppInputBorder(
        borderSide: BorderSide(width: 2),
        borderRadius: BorderRadius.all(Radius.circular(20)),
        gapPadding: 3,
      );
      final scaled = base.scale(2);
      expect(scaled.borderSide.width, 4);
      expect(scaled.borderRadius, AppRadius.all(20) * 2);
      expect(scaled.gapPadding, 6);
    });

    test('lerping keeps the gap of the end it lands away from', () {
      const from = AppInputBorder(
        borderRadius: BorderRadius.all(Radius.circular(16)),
        gapPadding: 2,
      );
      const to = AppInputBorder(
        borderRadius: BorderRadius.all(Radius.circular(22)),
        gapPadding: 6,
      );
      final fromLerp = to.lerpFrom(from, 0.5) as AppInputBorder;
      expect(fromLerp.borderRadius, BorderRadius.circular(19));
      expect(fromLerp.gapPadding, 2);
      final toLerp = from.lerpTo(to, 0.5) as AppInputBorder;
      expect(toLerp.borderRadius, BorderRadius.circular(19));
      expect(toLerp.gapPadding, 6);
    });

    test('equality and hashCode read every field', () {
      const base = AppInputBorder();
      expect(const AppInputBorder(), base);
      expect(const AppInputBorder().hashCode, base.hashCode);
      expect(base.copyWith(gapPadding: 5), isNot(base));
      expect(
        base.copyWith(borderSide: const BorderSide(width: 2)),
        isNot(base),
      );
      expect(base.copyWith(borderRadius: AppRadius.all(8)), isNot(base));
    });
  });

  group('withAppShapes', () {
    for (final (platform, control, card) in [
      (TargetPlatform.windows, 6.0, 8.0),
      (TargetPlatform.macOS, 6.0, 8.0),
      (TargetPlatform.linux, 6.0, 8.0),
      (TargetPlatform.android, 8.0, 12.0),
    ]) {
      final theme = ThemeData(
        useMaterial3: true,
        platform: platform,
      ).withAppShapes;

      test('cards, dialogs and menus take the card tier on $platform', () {
        expect(theme.cardTheme.shape, AppShape.all(card));
        final dialog = theme.dialogTheme.shape as RoundedSuperellipseBorder;
        expect(dialog.borderRadius, AppRadius.all(card));
        expect(dialog.side, theme.colorScheme.cabinRimSide);
        final menu = theme.popupMenuTheme.shape as RoundedSuperellipseBorder;
        expect(menu.borderRadius, AppRadius.all(card));
        expect(
          menu.side,
          BorderSide(color: HaraPalette.light.line, width: HaraSpace.hairline),
        );
        expect(theme.bottomSheetTheme.shape, AppShape.top(card));
        expect(theme.snackBarTheme.shape, AppShape.all(card));
        expect(theme.floatingActionButtonTheme.shape, AppShape.all(card));
      });

      test('controls take the control tier on $platform', () {
        expect(theme.chipTheme.shape, AppShape.full);
        expect(
          (theme.inputDecorationTheme.border as AppInputBorder).borderRadius,
          AppRadius.all(control),
        );
        expect(theme.navigationBarTheme.indicatorShape, AppShape.all(control));
        expect(theme.navigationRailTheme.indicatorShape, AppShape.all(control));
        expect(
          theme.progressIndicatorTheme.borderRadius,
          AppRadius.all(control),
        );
      });
    }
  });
}
