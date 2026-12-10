// Guards for the Hara A surfaces (v3.0): token-layer colors only, retired
// vermilion unread outside the palette, accent marks "current" and focus.
import 'dart:io';
import 'dart:math' as math;

import 'package:flutter_test/flutter_test.dart';
import 'package:kfusion/ui/disc_motif.dart';
import 'package:kfusion/ui/hara.dart';
import 'package:kfusion/ui/shape.dart';
import 'package:kfusion/ui/surface.dart';
import 'package:material_ui/material_ui.dart';

const aSurfaces = <String>[
  'lib/ui/hara.dart',
  'lib/ui/text_navigation.dart',
  'lib/views/dashboard/hara_dashboard.dart',
  'lib/views/proxies/hara_proxies.dart',
  'lib/views/proxies/setting.dart',
  'lib/views/proxies/card.dart',
  'lib/views/profiles/hara_profiles.dart',
  'lib/views/profiles/singbox_degradations.dart',
  'lib/views/profiles/universal_import.dart',
  'lib/views/profiles/add.dart',
  'lib/views/profiles/edit.dart',
  'lib/views/profiles/preview.dart',
  'lib/views/tools.dart',
  'lib/views/config/general.dart',
  'lib/views/config/on_demand.dart',
  'lib/views/config/network.dart',
  'lib/views/config/dns.dart',
  'lib/views/config/override.dart',
  'lib/views/config/tun.dart',
  'lib/widgets/config_item.dart',
  'lib/widgets/edit_view.dart',
  'lib/widgets/input.dart',
  'lib/widgets/chip_title.dart',
  'lib/widgets/record_table.dart',
  'lib/views/resources.dart',
  'lib/views/logs.dart',
  'lib/views/developer.dart',
  'lib/views/about.dart',
  'lib/views/access.dart',
  'lib/views/backup_and_restore.dart',
  'lib/views/disclaimer.dart',
  'lib/views/theme.dart',
  'lib/views/theme_preview.dart',
];

const tokenLayer = 'lib/ui/hara.dart';

Iterable<File> libFiles() => Directory('lib')
    .listSync(recursive: true)
    .whereType<File>()
    .where((file) => file.path.endsWith('.dart'));

String read(String path) => File(path).readAsStringSync();

void main() {
  group('Hara A standards', () {
    test('radii come only from the v3.0 semantic tiers', () {
      const allowed = {
        'AppRadius.none',
        'AppRadius.controlOf',
        'AppRadius.cardOf',
        'AppCorner.none',
        'AppCorner.controlOf',
        'AppCorner.cardOf',
        'AppShape.none',
        'AppShape.circle',
        'AppShape.controlOf',
        'AppShape.cardOf',
      };
      final offenders = <String>[];
      for (final path in aSurfaces) {
        final source = read(path);
        for (final match in RegExp(r'BorderRadius\.\w+').allMatches(source)) {
          if (match.group(0) != 'BorderRadius.zero') {
            offenders.add('$path: ${match.group(0)}');
          }
        }
        for (final match in RegExp(
          r'App(?:Radius|Corner|Shape)\.\w+',
        ).allMatches(source)) {
          final token = match.group(0)!;
          // The expiry chip is a chip: the pill is its tier.
          if (token == 'AppShape.full' &&
              path == 'lib/widgets/chip_title.dart') {
            continue;
          }
          if (!allowed.contains(token)) {
            offenders.add('$path: $token');
          }
        }
      }
      expect(offenders, isEmpty, reason: offenders.join('\n'));
    });

    test('the retired corner tiers and bare radius literals stay out', () {
      final retired = RegExp(
        r'App(?:Corner|Radius|Shape)\.(?:hara|button|xs|sm|md|lg|xl|floating|xxl|alert|input)\b',
      );
      final bare = RegExp(r'(?:BorderRadius|Radius)\.circular\(\s*[0-9]');
      // The caption glyph's own geometry and the input border's desktop
      // default are the only numeric radii, both inside the token layer.
      const bareHomes = {'lib/ui/icons/caption_icon.dart', 'lib/ui/shape.dart'};
      final offenders = <String>[];
      for (final file in libFiles()) {
        final source = file.readAsStringSync();
        if (retired.hasMatch(source)) {
          offenders.add('${file.path}: retired tier');
        }
        if (!bareHomes.contains(file.path) && bare.hasMatch(source)) {
          offenders.add('${file.path}: bare radius literal');
        }
      }
      expect(offenders, isEmpty, reason: offenders.join('\n'));
    });

    test('the pill lives only on chips and the text loupe', () {
      const pillHomes = {
        'lib/ui/shape.dart',
        'lib/ui/chip.dart',
        'lib/widgets/chip_title.dart',
        // Functional exemption: the magnifier loupe is a capsule by shape.
        'lib/ui/text_loupe.dart',
      };
      final offenders = <String>[];
      for (final file in libFiles()) {
        if (pillHomes.contains(file.path)) continue;
        if (RegExp(
          r'App(?:Shape|Radius)\.full\b',
        ).hasMatch(file.readAsStringSync())) {
          offenders.add(file.path);
        }
      }
      expect(offenders, isEmpty, reason: offenders.join('\n'));
    });

    test('no shadows and no gradients', () {
      final offenders = <String>[];
      for (final path in aSurfaces) {
        final source = read(path);
        for (final token in const [
          'BoxShadow',
          'LinearGradient',
          'RadialGradient',
          'SweepGradient',
        ]) {
          if (source.contains(token)) offenders.add('$path: $token');
        }
      }
      expect(offenders, isEmpty, reason: offenders.join('\n'));
    });

    test('color literals live only in the token layer', () {
      final literal = RegExp(
        r'Color\(0x|Color\.fromARGB|Color\.fromRGBO|\bColors\.\w+',
      );
      final offenders = <String>[];
      for (final path in aSurfaces) {
        if (path == tokenLayer) continue;
        for (final match in literal.allMatches(read(path))) {
          offenders.add('$path: ${match.group(0)}');
        }
      }
      expect(offenders, isEmpty, reason: offenders.join('\n'));
    });

    test('the retired vermilion is read nowhere outside the palette, and '
        'the accent marks current and focus only', () {
      final vermilionOffenders = <String>[];
      final accentOffenders = <String>[];
      const accentHomes = {
        'lib/ui/hara.dart',
        'lib/ui/disc_motif.dart',
        'lib/ui/surface.dart',
      };
      for (final file in libFiles()) {
        final source = file.readAsStringSync();
        if (!file.path.endsWith(tokenLayer) &&
            RegExp(r'\.vermilion(?![A-Za-z])').hasMatch(source)) {
          vermilionOffenders.add(file.path);
        }
        if (!accentHomes.contains(file.path) &&
            RegExp(r'\.accent(?![A-Za-z])').hasMatch(source)) {
          accentOffenders.add(file.path);
        }
      }
      expect(
        vermilionOffenders,
        isEmpty,
        reason: vermilionOffenders.join('\n'),
      );
      expect(accentOffenders, isEmpty, reason: accentOffenders.join('\n'));
    });

    test('the v3.0 semantic colours keep their settled values', () {
      expect(HaraPalette.light.accent, const Color(0xFFB5322B));
      expect(HaraPalette.dark.accent, const Color(0xFFE06A5E));
      expect(HaraPalette.light.onAccent, const Color(0xFFFFFFFF));
      expect(HaraPalette.dark.onAccent, const Color(0xFF1A1A1A));
      expect(HaraPalette.light.danger, const Color(0xFFB42318));
      expect(HaraPalette.dark.danger, const Color(0xFFF26D5B));
      expect(
        HaraPalette.of(Brightness.dark, pureBlack: true).danger,
        const Color(0xFFF26D5B),
      );
      expect(HaraPalette.light.borderStrong, const Color(0xFF8A8A84));
      expect(HaraPalette.dark.borderStrong, const Color(0xFF6E6E66));
      expect(HaraPalette.light.success, const Color(0xFF1B6B3A));
      expect(HaraPalette.dark.success, const Color(0xFF4CAF6D));
      expect(HaraPalette.light.warning, const Color(0xFF8A5A00));
      expect(HaraPalette.dark.warning, const Color(0xFFD99A2B));
      expect(HaraPalette.light.info, const Color(0xFF175CD3));
      expect(HaraPalette.dark.info, const Color(0xFF6AA6FF));
    });

    test('onAccent is registered before any accent fill reads it, and no '
        'accent home fixes a white or black foreground', () {
      const onAccentHomes = {'lib/ui/hara.dart'};
      const accentHomes = {
        'lib/ui/hara.dart',
        'lib/ui/disc_motif.dart',
        'lib/ui/surface.dart',
      };
      final fixedForeground = RegExp(
        r'foregroundColor:\s*(Colors\.(white|black)|'
        r'Color\(0xFF(FFFFFF|1A1A1A)\))',
      );
      final offenders = <String>[];
      for (final file in libFiles()) {
        final source = file.readAsStringSync();
        if (!onAccentHomes.contains(file.path) &&
            RegExp(r'\.onAccent(?![A-Za-z])').hasMatch(source)) {
          offenders.add('${file.path}: unregistered onAccent reader');
        }
        if (accentHomes.contains(file.path) &&
            fixedForeground.hasMatch(source)) {
          offenders.add('${file.path}: fixed foreground on an accent home');
        }
      }
      expect(offenders, isEmpty, reason: offenders.join('\n'));
    });

    test('the A surfaces read no seeded color scheme', () {
      final offenders = <String>[];
      for (final path in aSurfaces) {
        if (read(path).contains('colorScheme')) {
          offenders.add(path);
        }
      }
      expect(offenders, isEmpty, reason: offenders.join('\n'));
    });

    test('loading is a line on a track, never a gradient ring', () {
      final loading = read('lib/ui/loading.dart');
      for (final token in const [
        'SweepGradient',
        'CircularProgressIndicator',
        'drawArc',
        'drawCircle',
      ]) {
        expect(
          loading.contains(token),
          isFalse,
          reason: 'loading.dart: $token',
        );
      }
      const sweepWhitelist = {
        'lib/pages/scan.dart',
        'lib/ui/liquid_glass.dart',
      };
      final offenders = <String>[];
      for (final file in libFiles()) {
        if (sweepWhitelist.contains(file.path)) continue;
        if (file.readAsStringSync().contains('SweepGradient')) {
          offenders.add(file.path);
        }
      }
      expect(offenders, isEmpty, reason: offenders.join('\n'));
    });

    test('HaraDot is built only on whitelisted surfaces', () {
      const whitelist = <String>{
        tokenLayer,
        'lib/views/proxies/hara_proxies.dart',
        'lib/views/profiles/hara_profiles.dart',
      };
      final offenders = <String>[];
      for (final file in libFiles()) {
        if (whitelist.contains(file.path)) continue;
        if (file.readAsStringSync().contains('HaraDot(')) {
          offenders.add(file.path);
        }
      }
      expect(offenders, isEmpty, reason: offenders.join('\n'));
    });

    test('the disc mark geometry has exactly one home', () {
      final definitions = libFiles()
          .where(
            (file) => file.readAsStringSync().contains('class DiscGeometry'),
          )
          .map((file) => file.path)
          .toList();
      expect(definitions, ['lib/ui/disc_motif.dart']);
      final source = read('lib/ui/disc_motif.dart');
      for (final constant in const ['dotDirection =', 'dotDiameterRatio =']) {
        expect(
          constant.allMatches(source).length,
          1,
          reason: '$constant must be declared exactly once',
        );
      }
    });

    // The dialog layer is a shared component: held by this pin, not aSurfaces.
    test('the dialog layer stays off the glass and the pill', () {
      final source = read('lib/ui/dialog.dart');
      for (final token in const [
        '_AlertGlass',
        'LiquidGlassStyle',
        'LiquidGlassRim',
        'glassFillOf',
        'glassMenuShadows',
        'AppShape.full',
        'BoxShadow',
      ]) {
        expect(source.contains(token), isFalse, reason: 'dialog.dart: $token');
      }
      expect(source, contains('AppShape.cardOf(context)'));
      expect(source, contains('HaraHairline'));
    });

    // The sheet layer is a shared component family: held by this pin, not aSurfaces.
    test('the sheet layer takes the card tier and a control handle', () {
      final snap = read('lib/ui/snap_sheet.dart');
      expect(
        snap.contains('AppCorner.floating'),
        isFalse,
        reason: 'snap_sheet.dart: AppCorner.floating',
      );
      expect(snap, contains('AppRadius.top(AppCorner.cardOf(context))'));
      final paged = read('lib/ui/paged_sheet.dart');
      expect(
        paged.contains('AppCorner.floating'),
        isFalse,
        reason: 'paged_sheet.dart: AppCorner.floating',
      );
      expect(paged, contains('AppShape.top(AppCorner.cardOf(context))'));
      final form = read('lib/ui/form_sheet.dart');
      for (final token in const ['AppShape.xxl', 'dialogTheme.shape']) {
        expect(
          form.contains(token),
          isFalse,
          reason: 'form_sheet.dart: $token',
        );
      }
      expect(form, contains('AppShape.cardOf(context)'));
      expect(form, contains('HaraSpace.hairline'));
      final scaffold = read('lib/ui/scaffold.dart');
      expect(
        scaffold.contains('AppCorner.xxl'),
        isFalse,
        reason: 'scaffold.dart: AppCorner.xxl',
      );
      expect(scaffold, contains('AppRadius.top(AppCorner.cardOf(context))'));
      final header = read('lib/ui/sheet_header.dart');
      expect(
        header.contains('AppShape.all'),
        isFalse,
        reason: 'sheet_header.dart: AppShape.all',
      );
      expect(header, contains('AppShape.controlOf(context)'));
    });

    // The button layers are shared themes too: held by this pin, not aSurfaces.
    test('the button layers keep the control corner, never the pill', () {
      expect(AppCorner.controlFor(TargetPlatform.windows), 6.0);
      expect(AppCorner.controlFor(TargetPlatform.android), 8.0);
      expect(AppCorner.cardFor(TargetPlatform.windows), 8.0);
      expect(AppCorner.cardFor(TargetPlatform.android), 12.0);
      final shape = read('lib/ui/shape.dart');
      expect(shape.contains('_pillButton'), isFalse);
      expect(shape, contains('AppCorner.controlFor(platform)'));
      for (final file in const [
        'lib/ui/button.dart',
        'lib/ui/scaffold.dart',
        'lib/views/disclaimer.dart',
      ]) {
        final source = read(file);
        expect(
          source.contains('AppShape.full'),
          isFalse,
          reason: '$file: AppShape.full',
        );
      }
      final editor = read('lib/pages/editor.dart');
      expect(
        editor.contains('AppRadius.full'),
        isFalse,
        reason: 'editor.dart: AppRadius.full',
      );
      final disclaimer = read('lib/views/disclaimer.dart');
      expect(
        disclaimer.contains('FilledButton('),
        isFalse,
        reason: 'disclaimer.dart: FilledButton(',
      );
      expect(
        disclaimer.contains('OutlinedButton('),
        isFalse,
        reason: 'disclaimer.dart: OutlinedButton(',
      );
    });

    test('the disc mark keeps its settled values', () {
      expect(DiscGeometry.dotDirection, closeTo(157 * math.pi / 180, 1e-12));
      expect(DiscGeometry.dotDiameterRatio, 0.16);
      expect(DiscGeometry.dotRadius(216), closeTo(17.28, 1e-9));
      final center = DiscGeometry.dotCenter(const Offset(108, 108), 106.7);
      expect((center - const Offset(108, 108)).distance, closeTo(106.7, 1e-9));
    });

    test(
      'the dot painted on the settled disc spans 17.176 across, since the '
      'painter passes the ring mid-line radius rather than the disc size',
      () {
        const midLine = HaraSpace.ringSize / 2 - HaraSpace.ringStroke / 2;
        expect(DiscGeometry.dotRadius(midLine) * 2, closeTo(17.176, 1e-9));
      },
    );

    test('the retired vermilion stays the asset colour in both themes', () {
      expect(HaraPalette.light.vermilion, const Color(0xFF7F0019));
      expect(HaraPalette.dark.vermilion, const Color(0xFF7F0019));
      expect(
        HaraPalette.of(Brightness.dark, pureBlack: true).vermilion,
        const Color(0xFF7F0019),
      );
    });

    test('the palette carries the generated v3.0 values', () {
      expect(HaraPalette.light.bg, const Color(0xFFFAFAF7));
      expect(HaraPalette.light.surface, const Color(0xFFFFFFFF));
      expect(HaraPalette.light.ink, const Color(0xFF1A1A1A));
      expect(HaraPalette.light.sub, const Color(0xFF595954));
      expect(HaraPalette.light.dim, const Color(0xFFA8A8A8));
      expect(HaraPalette.light.line, const Color(0xFFE6E6E2));
      expect(HaraPalette.dark.bg, const Color(0xFF131311));
      expect(HaraPalette.dark.surface, const Color(0xFF1C1C19));
      expect(HaraPalette.dark.ink, const Color(0xFFECECE6));
      expect(HaraPalette.dark.sub, const Color(0xFFA9A9A1));
      expect(HaraPalette.dark.dim, const Color(0xFF75756E));
      expect(HaraPalette.dark.line, const Color(0xFF2C2C28));
      final black = HaraPalette.of(Brightness.dark, pureBlack: true);
      expect(black.bg, const Color(0xFF000000));
      expect(black.line, const Color(0xFF1C1C1C));
      expect(black.surface, const Color(0xFF1C1C19));
    });

    test(
      'the focus ring is a 2 dp accent outline, never the seeded primary',
      () {
        for (final palette in [HaraPalette.light, HaraPalette.dark]) {
          final side = focusRingSide(palette);
          expect(side.color, palette.accent);
          expect(side.width, 2.0);
          final standing = focusRingSide(palette, standsOff: true);
          expect(standing.color, palette.accent);
          expect(standing.width, 2.0);
          expect(standing.strokeAlign, 2.0);
        }
        final source = read('lib/ui/surface.dart');
        expect(source.contains('colorScheme.primary'), isFalse);
      },
    );

    test('no Material switch stands on the A surfaces', () {
      final offenders = <String>[];
      for (final path in aSurfaces) {
        if (RegExp(r'\bSwitch\(').hasMatch(read(path))) {
          offenders.add(path);
        }
      }
      expect(offenders, isEmpty, reason: offenders.join('\n'));
    });

    test('the record table and the title chips read the palette', () {
      final table = read('lib/widgets/record_table.dart');
      expect(table, contains('HaraHairline'));
      expect(table, contains('context.haraPalette'));
      expect(table.contains('raisedSurfaceLevel'), isFalse);
      final chips = read('lib/widgets/chip_title.dart');
      expect(chips, contains('palette.danger'));
      expect(chips, contains('palette.surface'));
      expect(chips.contains('raisedSurfaceLevel'), isFalse);
    });

    // Caption glyphs replicate the Segoe Fluent icons: a one-pixel stroke.
    test('the caption glyph keeps its one-pixel stroke', () {
      final source = read('lib/ui/icons/caption_icon.dart');
      final stroke = RegExp(r'strokeWidth = ([0-9.]+)').firstMatch(source);
      expect(stroke?.group(1), '1');
      expect(source.contains('Glyph.strokeWidth'), isFalse);
    });

    // Display serif (D28-06): declared once in the pubspec, token layer only.
    test('the display serif is bundled and named only in the token layer', () {
      expect(HaraText.displayFamily, 'NotoSerifSC');
      final pubspec = read('pubspec.yaml');
      expect(pubspec, contains('family: NotoSerifSC'));
      expect(pubspec, contains('assets/fonts/NotoSerifSC-Regular.ttf'));
      final asset = File('assets/fonts/NotoSerifSC-Regular.ttf');
      expect(asset.existsSync(), isTrue);
      expect(asset.lengthSync(), greaterThan(500000));
      final offenders = <String>[];
      for (final file in libFiles()) {
        if (file.path.endsWith(tokenLayer)) continue;
        if (file.readAsStringSync().contains('NotoSerifSC')) {
          offenders.add(file.path);
        }
      }
      expect(offenders, isEmpty, reason: offenders.join('\n'));
      final source = read(tokenLayer);
      expect('display: true'.allMatches(source).length, 2);
    });

    // Dialogs and the navigation bar stand on the palette surface step.
    test('dialogs and the navigation bar stand on the palette surface', () {
      final dialog = read('lib/ui/dialog.dart');
      expect(dialog, contains('backgroundColor: palette.surface'));
      expect(dialog.contains('backgroundColor: palette.bg'), isFalse);
      final surface = read('lib/ui/surface.dart');
      expect('backgroundColor: palette.surface'.allMatches(surface).length, 2);
    });

    test('no Han string literals in lib beyond the pinned exemptions', () {
      // The pinned files hold locale data, config match patterns and
      // the degradation ledger's pre-code match layer, kept so ledgers
      // written before coded reasons still present localized.
      const exemptions = <String, int>{
        'lib/common/country_name.dart': 59,
        'lib/models/config.dart': 11,
        'lib/views/profiles/singbox_degradations.dart': 12,
      };
      bool inScope(String path) {
        if (path.startsWith('lib/l10n/intl/')) return false;
        if (path.contains('/generated/')) return false;
        if (path.endsWith('.g.dart') || path.endsWith('.freezed.dart')) {
          return false;
        }
        return true;
      }

      int hanLiterals(String source) =>
          (_HanLiteralScanner(source)..scan()).count;

      // Probes pin the lexical reading: comments never count, and an
      // apostrophe or a raw string ahead of a literal cannot hide it.
      final probes = <String, int>{
        "// profile's note\nfinal a = '尾标';\nfinal b = 'x';": 1,
        "/* don't */ final b = '值'; final c = 'y';": 1,
        "final c = r'\\'; final d = '后继'; final e = 'z';": 1,
        "final e = r'''a['\\\"]b'''; final f = '末尾'; final g = 'w';": 1,
        "final g = '外层 \${'内层'}';": 2,
        "// '注释' 里的引号\nfinal h = 'plain';": 0,
        "final i = '插值 \$name 与 \${'嵌套'}';": 2,
        "final j = 'it\\'s 值';": 1,
      };
      for (final probe in probes.entries) {
        expect(hanLiterals(probe.key), probe.value, reason: probe.key);
      }

      final dartFiles =
          Directory('lib')
              .listSync(recursive: true)
              .whereType<File>()
              .map((file) => file.path.replaceAll('\\', '/'))
              .where((path) => path.endsWith('.dart') && inScope(path))
              .toList()
            ..sort();
      final offenders = <String>[];
      for (final path in dartFiles) {
        final count = hanLiterals(read(path));
        final pinned = exemptions[path] ?? 0;
        if (count != pinned) {
          offenders.add('$path: $count Han literals, pinned $pinned');
        }
      }
      for (final path in exemptions.keys) {
        if (!dartFiles.contains(path)) {
          offenders.add('$path: pinned but missing from lib/');
        }
      }
      expect(offenders, isEmpty, reason: offenders.join('\n'));
    });
  });
}

// Lexical counterpart of the scan this gate used to approximate with a
// regular expression: comments are skipped, raw and triple-quoted
// strings are read as the compiler reads them, and a string nested in
// an interpolation counts on its own.
class _HanLiteralScanner {
  _HanLiteralScanner(this.source);

  final String source;
  int _pos = 0;
  int count = 0;

  static final RegExp _han = RegExp(r'[一-鿿]');

  int get _length => source.length;

  String? _peek(int ahead) =>
      _pos + ahead < _length ? source[_pos + ahead] : null;

  static bool _isIdentifierStart(String char) {
    final unit = char.codeUnitAt(0);
    return (unit >= 0x41 && unit <= 0x5A) ||
        (unit >= 0x61 && unit <= 0x7A) ||
        unit == 0x5F ||
        unit == 0x24;
  }

  static bool _isIdentifierPart(String char) =>
      _isIdentifierStart(char) ||
      (char.codeUnitAt(0) >= 0x30 && char.codeUnitAt(0) <= 0x39);

  void scan() {
    while (_pos < _length) {
      final char = source[_pos];
      if (char == '/' && _peek(1) == '/') {
        _skipLineComment();
      } else if (char == '/' && _peek(1) == '*') {
        _skipBlockComment();
      } else if (char == "'" || char == '"') {
        if (_string(raw: false)) count++;
      } else if (char == 'r' && (_peek(1) == "'" || _peek(1) == '"')) {
        _pos++;
        if (_string(raw: true)) count++;
      } else {
        _pos++;
      }
    }
  }

  void _skipLineComment() {
    while (_pos < _length && source[_pos] != '\n') {
      _pos++;
    }
  }

  void _skipBlockComment() {
    var depth = 0;
    while (_pos < _length) {
      if (source.startsWith('/*', _pos)) {
        depth++;
        _pos += 2;
      } else if (source.startsWith('*/', _pos)) {
        depth--;
        _pos += 2;
        if (depth == 0) return;
      } else {
        _pos++;
      }
    }
  }

  bool _string({required bool raw}) {
    final quote = source[_pos];
    final triple = _peek(1) == quote && _peek(2) == quote;
    _pos += triple ? 3 : 1;
    var hasHan = false;
    while (_pos < _length) {
      final char = source[_pos];
      if (triple) {
        if (char == quote && _peek(1) == quote && _peek(2) == quote) {
          _pos += 3;
          return hasHan;
        }
      } else if (char == quote) {
        _pos++;
        return hasHan;
      }
      if (!raw && char == '\\') {
        _pos += 2;
        continue;
      }
      if (!raw && char == r'$') {
        if (_peek(1) == '{') {
          _pos += 2;
          _scanInterpolation();
          continue;
        }
        final next = _peek(1);
        if (next != null && _isIdentifierStart(next)) {
          _pos++;
          while (_pos < _length && _isIdentifierPart(source[_pos])) {
            _pos++;
          }
          continue;
        }
        _pos++;
        continue;
      }
      if (_han.hasMatch(char)) hasHan = true;
      _pos++;
    }
    return hasHan;
  }

  void _scanInterpolation() {
    var depth = 1;
    while (_pos < _length && depth > 0) {
      final char = source[_pos];
      if (char == '/' && _peek(1) == '/') {
        _skipLineComment();
      } else if (char == '/' && _peek(1) == '*') {
        _skipBlockComment();
      } else if (char == "'" || char == '"') {
        if (_string(raw: false)) count++;
      } else if (char == 'r' && (_peek(1) == "'" || _peek(1) == '"')) {
        _pos++;
        if (_string(raw: true)) count++;
      } else if (char == '{') {
        depth++;
        _pos++;
      } else if (char == '}') {
        depth--;
        _pos++;
      } else {
        _pos++;
      }
    }
  }
}
