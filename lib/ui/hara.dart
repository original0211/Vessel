import 'package:material_ui/material_ui.dart';

/// GENERATED from tokens.source.json (design system v3.0.1 values) by
/// generate.py in ~/workspace/design-tokens -- GENERATED, do not edit by hand.
class HaraPalette {
  const HaraPalette({
    required this.bg,
    required this.surface,
    required this.ink,
    required this.sub,
    required this.dim,
    required this.line,
    required this.borderStrong,
    required this.accent,
    required this.onAccent,
    required this.danger,
    required this.success,
    required this.warning,
    required this.info,
    required this.vermilion,
  });

  // The one literal allowed outside a palette instance: fully clear, for
  // slots that must keep their geometry while showing nothing (the mode
  // row's unselected underlines).
  static const Color transparent = Color(0x00000000);

  final Color bg;
  final Color surface;
  final Color ink;
  final Color sub;
  final Color dim;
  final Color line;

  final Color borderStrong;

  final Color accent;

  /// Text/icon on accent fills; dark mode takes dark text (white on
  /// #E06A5E is only 3.28:1). No fill reads it yet; the guard pins that.
  final Color onAccent;
  final Color danger;
  final Color success;
  final Color warning;
  final Color info;

  /// Retired product-mark colour (#7F0019), asset-only. Do not use in UI.
  final Color vermilion;

  static const light = HaraPalette(
    bg: Color(0xFFFAFAF7),
    surface: Color(0xFFFFFFFF),
    ink: Color(0xFF1A1A1A),
    sub: Color(0xFF595954),
    dim: Color(0xFFA8A8A8),
    line: Color(0xFFE6E6E2),
    borderStrong: Color(0xFF8A8A84),
    accent: Color(0xFFB5322B),
    onAccent: Color(0xFFFFFFFF),
    danger: Color(0xFFB42318),
    success: Color(0xFF1B6B3A),
    warning: Color(0xFF8A5A00),
    info: Color(0xFF175CD3),
    vermilion: Color(0xFF7F0019),
  );

  static const dark = HaraPalette(
    bg: Color(0xFF131311),
    surface: Color(0xFF1C1C19),
    ink: Color(0xFFECECE6),
    sub: Color(0xFFA9A9A1),
    dim: Color(0xFF75756E),
    line: Color(0xFF2C2C28),
    borderStrong: Color(0xFF6E6E66),
    accent: Color(0xFFE06A5E),
    onAccent: Color(0xFF1A1A1A),
    danger: Color(0xFFF26D5B),
    success: Color(0xFF4CAF6D),
    warning: Color(0xFFD99A2B),
    info: Color(0xFF6AA6FF),
    vermilion: Color(0xFF7F0019),
  );

  factory HaraPalette.of(Brightness brightness, {bool pureBlack = false}) {
    if (brightness == Brightness.light) return light;
    if (!pureBlack) return dark;
    return dark.copyWith(
      bg: const Color(0xFF000000),
      line: const Color(0xFF1C1C1C),
    );
  }

  HaraPalette copyWith({Color? bg, Color? line}) {
    return HaraPalette(
      bg: bg ?? this.bg,
      surface: surface,
      ink: ink,
      sub: sub,
      dim: dim,
      line: line ?? this.line,
      borderStrong: borderStrong,
      accent: accent,
      onAccent: onAccent,
      danger: danger,
      success: success,
      warning: warning,
      info: info,
      vermilion: vermilion,
    );
  }

  @override
  bool operator ==(Object other) {
    return other is HaraPalette &&
        other.bg == bg &&
        other.surface == surface &&
        other.ink == ink &&
        other.sub == sub &&
        other.dim == dim &&
        other.line == line &&
        other.borderStrong == borderStrong &&
        other.accent == accent &&
        other.onAccent == onAccent &&
        other.danger == danger &&
        other.success == success &&
        other.warning == warning &&
        other.info == info &&
        other.vermilion == vermilion;
  }

  @override
  int get hashCode => Object.hash(
    bg,
    surface,
    ink,
    sub,
    dim,
    line,
    borderStrong,
    accent,
    onAccent,
    danger,
    success,
    warning,
    info,
    vermilion,
  );
}

/// Carries the [HaraPalette] on the theme so migrated surfaces read one
/// token source while unmigrated surfaces keep the cabin tokens untouched.
class HaraTheme extends ThemeExtension<HaraTheme> {
  const HaraTheme(this.palette);

  final HaraPalette palette;

  @override
  HaraTheme copyWith({HaraPalette? palette}) {
    return HaraTheme(palette ?? this.palette);
  }

  @override
  HaraTheme lerp(ThemeExtension<HaraTheme>? other, double t) {
    if (other is! HaraTheme) return this;
    return t < 0.5 ? this : other;
  }
}

extension HaraPaletteContext on BuildContext {
  HaraPalette get haraPalette {
    return Theme.of(this).extension<HaraTheme>()?.palette ??
        HaraPalette.of(Theme.of(this).brightness);
  }
}

// GENERATED palette block ends here; everything below is hand-written.

/// The A type scale. Sizes, weights and tracking are the settled values of
/// the design spec; nothing here falls back to a second reading.
abstract final class HaraText {
  // Display steps read the bundled serif subset, with platform serif fallback.
  static const displayFamily = 'NotoSerifSC';
  static const displayFallback = <String>[
    'Noto Serif CJK SC',
    'Songti SC',
    'STSong',
    'SimSun',
  ];

  static TextStyle _of(
    BuildContext context, {
    required double size,
    required Color color,
    FontWeight weight = FontWeight.w400,
    double? letterSpacing,
    bool mono = false,
    bool display = false,
  }) {
    return TextStyle(
      fontSize: size,
      fontWeight: weight,
      letterSpacing: letterSpacing,
      color: color,
      fontFamily: display ? displayFamily : null,
      fontFamilyFallback: display ? displayFallback : null,
      fontFeatures: mono ? const [FontFeature.tabularFigures()] : null,
    );
  }

  static TextStyle brand(BuildContext context, Color color) {
    return _of(context, size: 10, letterSpacing: 3.4, color: color);
  }

  static TextStyle pageTitle(BuildContext context, Color color) {
    return _of(context, size: 20, color: color, display: true);
  }

  static TextStyle status(BuildContext context, Color color) {
    return _of(
      context,
      size: 15,
      weight: FontWeight.w500,
      letterSpacing: 6,
      color: color,
    );
  }

  static TextStyle statusNode(BuildContext context, Color color) {
    return _of(context, size: 12.5, color: color);
  }

  static TextStyle dataKey(BuildContext context, Color color) {
    return _of(context, size: 11.5, letterSpacing: 2.2, color: color);
  }

  static TextStyle dataValue(BuildContext context, Color color) {
    return _of(
      context,
      size: 13,
      weight: FontWeight.w500,
      color: color,
      mono: true,
    );
  }

  static TextStyle dataUnit(BuildContext context, Color color) {
    return _of(context, size: 11.5, color: color);
  }

  static TextStyle mode(
    BuildContext context,
    Color color, {
    required bool selected,
  }) {
    return _of(
      context,
      size: 13.5,
      weight: selected ? FontWeight.w500 : FontWeight.w400,
      color: color,
    );
  }

  static TextStyle sectionTitle(BuildContext context, Color color) {
    return _of(
      context,
      size: 11,
      letterSpacing: 3,
      color: color,
      display: true,
    );
  }

  static TextStyle nodeName(
    BuildContext context,
    Color color, {
    required bool current,
  }) {
    return _of(
      context,
      size: 15,
      weight: current ? FontWeight.w600 : FontWeight.w400,
      color: color,
    );
  }

  static TextStyle delay(BuildContext context, Color color) {
    return _of(
      context,
      size: 12.5,
      weight: FontWeight.w500,
      color: color,
      mono: true,
    );
  }

  static TextStyle delayUnit(BuildContext context, Color color) {
    return _of(context, size: 12, color: color);
  }

  static TextStyle untested(BuildContext context, Color color) {
    return _of(context, size: 12, color: color);
  }

  static TextStyle profileName(
    BuildContext context,
    Color color, {
    required bool current,
  }) {
    return _of(
      context,
      size: 17,
      weight: current ? FontWeight.w600 : FontWeight.w400,
      color: color,
    );
  }

  static TextStyle profileMeta(BuildContext context, Color color) {
    return _of(context, size: 12, color: color);
  }

  static TextStyle inUse(BuildContext context, Color color) {
    return _of(context, size: 11, letterSpacing: 2, color: color);
  }

  static TextStyle addRow(BuildContext context, Color color) {
    return _of(context, size: 14.5, color: color);
  }

  static TextStyle addRowArrow(BuildContext context, Color color) {
    return _of(context, size: 14, color: color);
  }

  static TextStyle navLabel(
    BuildContext context,
    Color color, {
    required bool current,
  }) {
    return _of(
      context,
      size: 12.5,
      weight: current ? FontWeight.w500 : FontWeight.w400,
      color: color,
    );
  }

  static TextStyle pageAction(BuildContext context, Color color) {
    return _of(context, size: 12.5, color: color);
  }

  static TextStyle action(BuildContext context, Color color) {
    return _of(context, size: 13.5, weight: FontWeight.w500, color: color);
  }

  static TextStyle payload(BuildContext context, Color color) {
    return _of(context, size: 12.5, color: color, mono: true);
  }
}

/// Settled A measurements: the single hairline, the page inset and the
/// vertical rhythm anchors shared by every migrated surface.
abstract final class HaraSpace {
  static const hairline = 0.7;
  static const pageInset = 28.0;
  static const navHeight = 64.0;
  static const navTopPadding = 15.0;
  static const navUnderlineGap = 6.0;
  static const navUnderlineWidth = 18.0;
  static const navUnderlineHeight = 2.0;
  static const railWidth = 200.0;
  static const contentMaxWidth = 720.0;
  static const wideContentMaxWidth = 960.0;
  static const ringSize = 216.0;
  static const ringStroke = 1.3;
  static const ringEmpty = 72.0;
  static const ringCompact = 28.0;
  static const dotStatus = 7.0;
  static const dotRow = 6.0;
  static const dotNameGap = 9.0;
  static const modeUnderline = 1.2;
  static const modeUnderlineGap = 5.0;
  static const modeItemGap = 30.0;
  static const brandTopGap = 12.0;
  static const ringTopGap = 58.0;
  static const statusTopGap = 32.0;
  static const nodeTopGap = 11.0;
  static const dataRowVertical = 13.5;
  static const listToModeGap = 34.0;
  static const modeToNavGap = 30.0;
  static const titleTopGap = 24.0;
  static const titleToFirstGroup = 42.0;
  static const groupGap = 36.0;
  static const sectionTitleGap = 8.0;
  static const sectionFooterGap = 8.0;
  static const localeGlyphGap = 4.0;
  static const nodeRowVertical = 14.5;
  static const titleToList = 38.0;
  static const profileRowVertical = 20.0;
  static const profileNameToMeta = 8.0;
  static const profileMetaGap = 3.0;
  static const listToAddGap = 46.0;
  static const addRowVertical = 15.0;
}

/// The one hairline of the A surfaces: 0.7 logical pixels, palette line
/// colour unless a caller overrides it.
class HaraHairline extends StatelessWidget {
  const HaraHairline({super.key, this.color});

  final Color? color;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: HaraSpace.hairline,
      child: ColoredBox(color: color ?? context.haraPalette.line),
    );
  }
}

/// The accent dot marking "current"; the whitelist test pins its homes.
class HaraDot extends StatelessWidget {
  const HaraDot({super.key, required this.size});

  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: context.haraPalette.accent,
        shape: BoxShape.circle,
      ),
    );
  }
}

class HaraToggleMark extends StatelessWidget {
  const HaraToggleMark({super.key, required this.value, required this.word});

  final bool value;
  final String word;

  @override
  Widget build(BuildContext context) {
    final palette = context.haraPalette;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          width: HaraSpace.dotRow,
          height: HaraSpace.dotRow,
          child: value
              ? Container(
                  decoration: BoxDecoration(
                    color: palette.ink,
                    shape: BoxShape.circle,
                  ),
                )
              : null,
        ),
        const SizedBox(width: HaraSpace.dotNameGap),
        Text(
          word,
          style: HaraText.statusNode(
            context,
            value ? palette.ink : palette.dim,
          ),
        ),
      ],
    );
  }
}
