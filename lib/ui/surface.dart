import 'package:kfusion/ui/color.dart';
import 'package:kfusion/ui/hara.dart';
import 'package:kfusion/ui/typography.dart';
import 'package:material_ui/material_ui.dart';

/// `.agents/surfaces.md` explains the levels and why dark mode never steps
/// back down.
enum SurfaceLevel {
  page,
  card,
  block,
  inset;

  static SurfaceLevel floatingOf(ColorScheme colorScheme) =>
      colorScheme.brightness == Brightness.dark ? block : card;

  SurfaceLevel get next => switch (this) {
    page => card,
    card => block,
    block || inset => inset,
  };

  Color colorOf(ColorScheme colorScheme) {
    final dark = colorScheme.brightness == Brightness.dark;
    return switch (this) {
      page => dark ? colorScheme.surface : colorScheme.surfaceContainer,
      card => dark ? colorScheme.surfaceContainer : colorScheme.surfaceBright,
      block =>
        dark
            ? colorScheme.surfaceContainerHigh
            : colorScheme.surfaceContainerLow,
      inset => colorScheme.surfaceContainerHighest,
    };
  }
}

class SurfaceScope extends StatelessWidget {
  const SurfaceScope({super.key, required this.level, required this.child});

  final SurfaceLevel level;
  final Widget child;

  static SurfaceLevel of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<_SurfaceLevelScope>()?.level ??
      SurfaceLevel.page;

  @override
  Widget build(BuildContext context) {
    return _SurfaceLevelScope(level: level, child: child);
  }
}

class _SurfaceLevelScope extends InheritedWidget {
  const _SurfaceLevelScope({required this.level, required super.child});

  final SurfaceLevel level;

  @override
  bool updateShouldNotify(_SurfaceLevelScope oldWidget) =>
      level != oldWidget.level;
}

extension SurfaceContext on BuildContext {
  SurfaceLevel get surfaceLevel => SurfaceScope.of(this);

  SurfaceLevel get raisedSurfaceLevel => surfaceLevel.next;
}

extension ChromeSurfaceExt on ColorScheme {
  Color get chromeSurface => brightness == Brightness.dark
      ? surfaceContainerLow
      : surfaceContainerHighest;
}

/// The cabin panel kit of REDESIGN_CABIN_SPEC.md §1.2/§1.4: a rim
/// highlight edge and a soft shadow over the ladder steps.
extension CabinSurfaceExt on ColorScheme {
  Color get cabinRim => brightness == Brightness.dark
      ? Colors.white.withValues(alpha: 0.07)
      : const Color(0xFF181818).withValues(alpha: 0.06);

  BorderSide get cabinRimSide => BorderSide(color: cabinRim);

  List<BoxShadow> get cabinPanelShadows => [
    BoxShadow(
      color: brightness == Brightness.dark
          ? Colors.black.withValues(alpha: 0.4)
          : const Color(0xFF3C341E).withValues(alpha: 0.08),
      blurRadius: brightness == Brightness.dark ? 18 : 20,
      offset: const Offset(0, 8),
    ),
  ];

  List<BoxShadow> get cabinDockShadows => [
    BoxShadow(
      color: brightness == Brightness.dark
          ? Colors.black.withValues(alpha: 0.45)
          : const Color(0xFF3C341E).withValues(alpha: 0.13),
      blurRadius: 30,
      offset: const Offset(0, 16),
    ),
  ];

  /// The halo of the cabin core and inner ring (REDESIGN_CABIN_SPEC.md §1.3); the halo drops out in pure black.
  Color get cabinHalo => brightness == Brightness.dark
      ? (surface == Colors.black ? Colors.transparent : const Color(0xFF131516))
      : const Color(0xFFE7E2D4);

  Color get cabinRing => brightness == Brightness.dark
      ? const Color(0xFF2A2D2E)
      : const Color(0xFFE1DCCE);

  List<BoxShadow> get cabinDiscShadows => [
    BoxShadow(
      color: brightness == Brightness.dark
          ? Colors.black.withValues(alpha: 0.5)
          : const Color(0xFF3C341E).withValues(alpha: 0.14),
      blurRadius: 50,
      offset: Offset(0, brightness == Brightness.dark ? 24 : 14),
    ),
  ];
}

extension ElevatedSurfaceExt on ColorScheme {
  ColorScheme get elevated {
    if (brightness != Brightness.dark) {
      return this;
    }
    final lift =
        SurfaceLevel.card.colorOf(this).tone -
        SurfaceLevel.page.colorOf(this).tone;
    Color raise(Color color) => color.shiftTone(lift);
    return copyWith(
      surface: raise(surface),
      surfaceDim: raise(surfaceDim),
      surfaceBright: raise(surfaceBright),
      surfaceContainerLowest: raise(surfaceContainerLowest),
      surfaceContainerLow: raise(surfaceContainerLow),
      surfaceContainer: raise(surfaceContainer),
      surfaceContainerHigh: raise(surfaceContainerHigh),
      surfaceContainerHighest: raise(surfaceContainerHighest),
    );
  }
}

/// The scheme sheets present with; `.agents/surfaces.md` has the reason.
class ElevatedColorScheme extends ThemeExtension<ElevatedColorScheme> {
  const ElevatedColorScheme(this.colorScheme);

  final ColorScheme colorScheme;

  @override
  ElevatedColorScheme copyWith({ColorScheme? colorScheme}) =>
      ElevatedColorScheme(colorScheme ?? this.colorScheme);

  @override
  ElevatedColorScheme lerp(ElevatedColorScheme? other, double t) =>
      other == null
      ? this
      : ElevatedColorScheme(
          ColorScheme.lerp(colorScheme, other.colorScheme, t),
        );
}

class ElevatedSurfaceTheme extends StatelessWidget {
  const ElevatedSurfaceTheme({super.key, required this.child});

  final Widget child;

  static bool isIn(BuildContext context) =>
      context.getInheritedWidgetOfExactType<_ElevatedSurfaceScope>() != null;

  @override
  Widget build(BuildContext context) {
    return _ElevatedSurfaceScope(
      child: Theme(data: Theme.of(context).elevated, child: child),
    );
  }
}

class _ElevatedSurfaceScope extends InheritedWidget {
  const _ElevatedSurfaceScope({required super.child});

  @override
  bool updateShouldNotify(_ElevatedSurfaceScope oldWidget) => false;
}

extension AppSurfaceThemeExt on ThemeData {
  /// The frozen palette this theme carries.
  HaraPalette get palette =>
      extension<HaraTheme>()?.palette ?? HaraPalette.of(colorScheme.brightness);

  /// The Hara field pages and sheets stand on; the cabin ladder's page
  /// step stays for components, but the field itself is the palette's.
  Color get fieldColor => palette.bg;

  ThemeData get elevated {
    final scheme = extension<ElevatedColorScheme>()?.colorScheme;
    if (scheme == null) {
      return this;
    }
    return copyWith(colorScheme: scheme).withAppSurfaces;
  }

  ThemeData get withAppSurfaces {
    final field = fieldColor;
    final palette = this.palette;
    final card = SurfaceLevel.card.colorOf(colorScheme);
    final ring = focusRingStyle(palette);
    final standingRing = focusRingStyle(palette, standsOff: true);
    return copyWith(
      dividerTheme: dividerTheme.copyWith(
        color: colorScheme.onSurface.withValues(alpha: 0.14),
      ),
      canvasColor: field,
      scaffoldBackgroundColor: field,
      cardTheme: cardTheme.copyWith(color: card, elevation: 0),
      dialogTheme: dialogTheme.copyWith(backgroundColor: palette.surface),
      popupMenuTheme: popupMenuTheme.copyWith(color: field, elevation: 0),
      menuTheme: MenuThemeData(
        style: (menuTheme.style ?? const MenuStyle()).copyWith(
          backgroundColor: WidgetStatePropertyAll(field),
          elevation: const WidgetStatePropertyAll(0),
        ),
      ),
      navigationBarTheme: navigationBarTheme.copyWith(
        backgroundColor: palette.surface,
        elevation: 0,
        shadowColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        indicatorColor: Colors.transparent,
        iconTheme: WidgetStateProperty.resolveWith(
          (states) => IconThemeData(
            size: 24,
            color: states.contains(WidgetState.selected)
                ? colorScheme.onSurface
                : colorScheme.onSurfaceVariant.withValues(alpha: 0.72),
          ),
        ),
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return TextStyle(
            fontSize: AppTextStyle.caption1.size,
            height: AppTextStyle.caption1.leading / AppTextStyle.caption1.size,
            color: selected
                ? colorScheme.onSurface
                : colorScheme.onSurfaceVariant.withValues(alpha: 0.72),
            fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
          );
        }),
      ),
      bottomSheetTheme: bottomSheetTheme.copyWith(
        backgroundColor: field,
        modalBackgroundColor: field,
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: standingRing.merge(filledButtonTheme.style),
      ),
      textButtonTheme: TextButtonThemeData(
        style: ring.merge(textButtonTheme.style),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: ring.merge(outlinedButtonTheme.style),
      ),
      iconButtonTheme: IconButtonThemeData(
        style: ring.merge(iconButtonTheme.style),
      ),
    );
  }
}

const _focusRingWidth = 2.0;
const _focusRingGap = 1.0;

/// The v3.0 focus outline: 2 dp of the brand accent, read here only.
BorderSide focusRingSide(HaraPalette palette, {bool standsOff = false}) =>
    BorderSide(
      color: palette.accent,
      width: _focusRingWidth,
      strokeAlign: standsOff
          ? 1 + 2 * _focusRingGap / _focusRingWidth
          : BorderSide.strokeAlignInside,
    );

ButtonStyle focusRingStyle(HaraPalette palette, {bool standsOff = false}) =>
    ButtonStyle(
      side: WidgetStateProperty<BorderSide?>.fromMap({
        WidgetState.focused: focusRingSide(palette, standsOff: standsOff),
      }),
    );

BorderSide focusBorderSide(HaraPalette palette) =>
    BorderSide(color: palette.accent, width: _focusRingWidth);

Color focusWashColor(HaraPalette palette) =>
    palette.accent.withValues(alpha: 0.3);

/// [focusRingSide] on [shape] while focus is in [child], for ink not a button.
class FocusRing extends StatefulWidget {
  const FocusRing({
    super.key,
    required this.shape,
    this.standsOff = false,
    required this.child,
  });

  final OutlinedBorder shape;
  final bool standsOff;
  final Widget child;

  @override
  State<FocusRing> createState() => _FocusRingState();
}

class _FocusRingState extends State<FocusRing> {
  var _focused = false;

  void _handleFocusChange(bool focused) {
    if (focused != _focused) {
      setState(() => _focused = focused);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Focus(
      canRequestFocus: false,
      skipTraversal: true,
      includeSemantics: false,
      onFocusChange: _handleFocusChange,
      child: DecoratedBox(
        position: DecorationPosition.foreground,
        decoration: ShapeDecoration(
          shape: widget.shape.copyWith(
            side: _focused
                ? focusRingSide(
                    context.haraPalette,
                    standsOff: widget.standsOff,
                  )
                : BorderSide.none,
          ),
        ),
        child: widget.child,
      ),
    );
  }
}
