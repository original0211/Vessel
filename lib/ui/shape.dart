import 'dart:math' as math;
import 'dart:ui' show ClipOp, lerpDouble;

import 'package:kfusion/ui/hara.dart';
import 'package:kfusion/ui/surface.dart';
import 'package:material_ui/material_ui.dart';

/// Corner radii, design system v3.0 semantic tiers: control for buttons
/// and inputs, card for cards, dialogs, sheets and menus, [full] for the
/// pill (switch and chip only), [none] for square list rows.
abstract final class AppCorner {
  static const double none = 0;
  static const double full = 1000;

  static bool _isTouch(TargetPlatform platform) =>
      platform == TargetPlatform.android || platform == TargetPlatform.iOS;

  static double controlFor(TargetPlatform platform) =>
      _isTouch(platform) ? 8 : 6;

  static double cardFor(TargetPlatform platform) => _isTouch(platform) ? 12 : 8;

  static double controlOf(BuildContext context) =>
      controlFor(Theme.of(context).platform);

  static double cardOf(BuildContext context) =>
      cardFor(Theme.of(context).platform);

  static bool isTouch(TargetPlatform platform) => _isTouch(platform);

  static double fit(double shortestSide, TargetPlatform platform) {
    final limit = shortestSide / 3;
    if (limit >= cardFor(platform)) return cardFor(platform);
    if (limit >= controlFor(platform)) return controlFor(platform);
    return none;
  }
}

/// Hit-target floor, design system v3.0: 48 dp on touch platforms,
/// 32 dp on desktop (macOS and Linux take the desktop tier). The visual
/// may stay smaller where the hit area can grow past it.
abstract final class AppTapTarget {
  static double minFor(TargetPlatform platform) =>
      AppCorner.isTouch(platform) ? 48 : 32;

  static double minOf(BuildContext context) =>
      minFor(Theme.of(context).platform);
}

abstract final class AppRadius {
  static const BorderRadius none = BorderRadius.zero;
  static const BorderRadius full = BorderRadius.all(
    Radius.circular(AppCorner.full),
  );

  static BorderRadius controlOf(BuildContext context) =>
      BorderRadius.circular(AppCorner.controlOf(context));

  static BorderRadius cardOf(BuildContext context) =>
      BorderRadius.circular(AppCorner.cardOf(context));

  static BorderRadius all(double corner) => BorderRadius.circular(corner);

  static BorderRadius top(double corner) =>
      BorderRadius.vertical(top: Radius.circular(corner));

  static BorderRadius vertical({
    double top = AppCorner.none,
    double bottom = AppCorner.none,
  }) => BorderRadius.vertical(
    top: Radius.circular(top),
    bottom: Radius.circular(bottom),
  );
}

abstract final class AppShape {
  static const RoundedSuperellipseBorder none = RoundedSuperellipseBorder();
  static const RoundedSuperellipseBorder full = RoundedSuperellipseBorder(
    borderRadius: AppRadius.full,
  );
  static const CircleBorder circle = CircleBorder();

  static RoundedSuperellipseBorder controlOf(BuildContext context) =>
      RoundedSuperellipseBorder(borderRadius: AppRadius.controlOf(context));

  static RoundedSuperellipseBorder cardOf(BuildContext context) =>
      RoundedSuperellipseBorder(borderRadius: AppRadius.cardOf(context));

  static AppInputBorder inputOf(BuildContext context) =>
      AppInputBorder(borderRadius: AppRadius.controlOf(context));

  static RoundedSuperellipseBorder all(double corner) =>
      RoundedSuperellipseBorder(borderRadius: AppRadius.all(corner));

  static RoundedSuperellipseBorder top(double corner) =>
      RoundedSuperellipseBorder(borderRadius: AppRadius.top(corner));

  static RoundedSuperellipseBorder vertical({
    double top = AppCorner.none,
    double bottom = AppCorner.none,
  }) => RoundedSuperellipseBorder(
    borderRadius: AppRadius.vertical(top: top, bottom: bottom),
  );

  static RoundedSuperellipseBorder of(BorderRadius borderRadius) =>
      RoundedSuperellipseBorder(borderRadius: borderRadius);
}

class AppInputBorder extends InputBorder {
  const AppInputBorder({
    super.borderSide = const BorderSide(),
    this.borderRadius = const BorderRadius.all(Radius.circular(6)),
    this.gapPadding = 4.0,
  });

  final BorderRadius borderRadius;
  final double gapPadding;

  RoundedSuperellipseBorder get _shape =>
      RoundedSuperellipseBorder(borderRadius: borderRadius, side: borderSide);

  @override
  bool get isOutline => true;

  @override
  bool get preferPaintInterior => true;

  @override
  EdgeInsetsGeometry get dimensions => EdgeInsets.all(borderSide.width);

  @override
  AppInputBorder copyWith({
    BorderSide? borderSide,
    BorderRadius? borderRadius,
    double? gapPadding,
  }) {
    return AppInputBorder(
      borderSide: borderSide ?? this.borderSide,
      borderRadius: borderRadius ?? this.borderRadius,
      gapPadding: gapPadding ?? this.gapPadding,
    );
  }

  @override
  AppInputBorder scale(double t) {
    return AppInputBorder(
      borderSide: borderSide.scale(t),
      borderRadius: borderRadius * t,
      gapPadding: gapPadding * t,
    );
  }

  @override
  Path getInnerPath(Rect rect, {TextDirection? textDirection}) =>
      _shape.getInnerPath(rect, textDirection: textDirection);

  @override
  Path getOuterPath(Rect rect, {TextDirection? textDirection}) =>
      _shape.getOuterPath(rect, textDirection: textDirection);

  @override
  void paintInterior(
    Canvas canvas,
    Rect rect,
    Paint paint, {
    TextDirection? textDirection,
  }) => _shape.paintInterior(canvas, rect, paint, textDirection: textDirection);

  @override
  ShapeBorder? lerpFrom(ShapeBorder? a, double t) {
    if (a is AppInputBorder) {
      return AppInputBorder(
        borderSide: BorderSide.lerp(a.borderSide, borderSide, t),
        borderRadius: BorderRadius.lerp(a.borderRadius, borderRadius, t)!,
        gapPadding: a.gapPadding,
      );
    }
    return super.lerpFrom(a, t);
  }

  @override
  ShapeBorder? lerpTo(ShapeBorder? b, double t) {
    if (b is AppInputBorder) {
      return AppInputBorder(
        borderSide: BorderSide.lerp(borderSide, b.borderSide, t),
        borderRadius: BorderRadius.lerp(borderRadius, b.borderRadius, t)!,
        gapPadding: b.gapPadding,
      );
    }
    return super.lerpTo(b, t);
  }

  @override
  void paint(
    Canvas canvas,
    Rect rect, {
    double? gapStart,
    double gapExtent = 0.0,
    double gapPercentage = 0.0,
    TextDirection? textDirection,
  }) {
    final outline = rect.deflate(borderSide.width / 2);
    if (gapStart == null || gapExtent <= 0.0 || gapPercentage == 0.0) {
      _shape.paint(canvas, rect, textDirection: textDirection);
      return;
    }
    final extent = lerpDouble(
      0.0,
      gapExtent + gapPadding * 2.0,
      gapPercentage,
    )!;
    final start = switch (textDirection ?? TextDirection.ltr) {
      TextDirection.rtl => gapStart + gapPadding - extent,
      TextDirection.ltr => gapStart - gapPadding,
    };
    final radii = borderRadius.resolve(textDirection);
    final left = outline.left + math.max(0.0, start);
    final depth =
        math.max(radii.topLeft.y, radii.topRight.y) + borderSide.width;
    canvas
      ..save()
      ..clipRect(
        Rect.fromLTRB(
          left,
          outline.top - borderSide.width,
          left + extent,
          outline.top + depth,
        ),
        clipOp: ClipOp.difference,
      );
    _shape.paint(canvas, rect, textDirection: textDirection);
    canvas.restore();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    return other is AppInputBorder &&
        other.borderSide == borderSide &&
        other.borderRadius == borderRadius &&
        other.gapPadding == gapPadding;
  }

  @override
  int get hashCode => Object.hash(borderSide, borderRadius, gapPadding);
}

extension AppShapeThemeExt on ThemeData {
  BorderSide get _menuRim => BorderSide(
    color: (extension<HaraTheme>()?.palette ?? HaraPalette.of(brightness)).line,
    width: HaraSpace.hairline,
  );

  ThemeData get withAppShapes {
    final control = AppShape.all(AppCorner.controlFor(platform));
    final card = AppShape.all(AppCorner.cardFor(platform));
    final buttonShape = ButtonStyle(shape: WidgetStatePropertyAll(control));
    return copyWith(
      cardTheme: cardTheme.copyWith(shape: card),
      dialogTheme: dialogTheme.copyWith(
        shape: card.copyWith(side: colorScheme.cabinRimSide),
      ),
      bottomSheetTheme: bottomSheetTheme.copyWith(
        shape: AppShape.top(AppCorner.cardFor(platform)),
      ),
      snackBarTheme: snackBarTheme.copyWith(shape: card),
      tooltipTheme: tooltipTheme.copyWith(
        // A decoration replaces Material's tooltip colours too, so restate them.
        decoration: ShapeDecoration(
          shape: control,
          color: switch (brightness) {
            Brightness.dark => Colors.white.withAlpha(230),
            Brightness.light => Colors.grey[700]!.withAlpha(230),
          },
        ),
      ),
      chipTheme: chipTheme.copyWith(shape: AppShape.full),
      popupMenuTheme: popupMenuTheme.copyWith(
        shape: card.copyWith(side: _menuRim),
      ),
      menuTheme: MenuThemeData(
        style: (menuTheme.style ?? const MenuStyle()).copyWith(
          shape: WidgetStatePropertyAll(card.copyWith(side: _menuRim)),
        ),
      ),
      inputDecorationTheme: inputDecorationTheme.copyWith(
        border: AppInputBorder(
          borderRadius: AppRadius.all(AppCorner.controlFor(platform)),
        ),
      ),
      floatingActionButtonTheme: floatingActionButtonTheme.copyWith(
        shape: card,
      ),
      navigationBarTheme: navigationBarTheme.copyWith(indicatorShape: control),
      navigationRailTheme: navigationRailTheme.copyWith(
        indicatorShape: control,
      ),
      progressIndicatorTheme: progressIndicatorTheme.copyWith(
        borderRadius: AppRadius.all(AppCorner.controlFor(platform)),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: filledButtonTheme.style?.merge(buttonShape) ?? buttonShape,
      ),
      textButtonTheme: TextButtonThemeData(
        style: textButtonTheme.style?.merge(buttonShape) ?? buttonShape,
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: outlinedButtonTheme.style?.merge(buttonShape) ?? buttonShape,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: elevatedButtonTheme.style?.merge(buttonShape) ?? buttonShape,
      ),
      iconButtonTheme: IconButtonThemeData(
        style: iconButtonTheme.style?.merge(buttonShape) ?? buttonShape,
      ),
    );
  }
}
