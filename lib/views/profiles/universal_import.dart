import 'dart:async';
import 'dart:convert';
import 'dart:math' as math;
import 'dart:typed_data';

import 'package:kfusion/common/common.dart';
import 'package:kfusion/enum/enum.dart';
import 'package:kfusion/core/singbox/singbox_runner.dart';
import 'package:kfusion/features/config_hub/config_hub.dart';
import 'package:kfusion/features/form/form.dart';
import 'package:kfusion/l10n/l10n.dart';
import 'package:kfusion/models/models.dart';
import 'package:kfusion/providers/providers.dart';
import 'package:kfusion/state.dart';
import 'package:kfusion/ui/icons/icons.dart';
import 'package:kfusion/views/profiles/singbox_degradations.dart';
import 'package:kfusion/widgets/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Universal import: any Clash YAML, sing-box JSON (stored natively),
/// base64 subscription becomes one file profile of Clash YAML, optionally
/// under a routing template. Failures are shown, never silently imported.
class UniversalImportView extends ConsumerStatefulWidget {
  const UniversalImportView({super.key});

  @override
  ConsumerState<UniversalImportView> createState() =>
      _UniversalImportViewState();
}

/// The display name of a routing template; templates carry only an id,
/// so the name is localized here at the one place they are presented.
String routingTemplateLabel(AppLocalizations l10n, RoutingTemplate template) {
  if (template.id == kfusionDefaultTemplate.id) {
    return l10n.routingTemplateDefault;
  }
  if (template.id == keepOriginalTemplate.id) {
    return l10n.routingTemplateKeepOriginal;
  }
  return template.id;
}

class _UniversalImportViewState extends ConsumerState<UniversalImportView> {
  final _urlController = TextEditingController();
  final _pasteController = TextEditingController();
  final _labelController = TextEditingController();

  AppLocalizations get _l10n => context.appLocalizations;
  var _templateId = kfusionDefaultTemplate.id;
  IrParseResult? _preview;
  ConfigFormat? _format;
  String _rawContent = '';
  String? _error;
  String? _exportMessage;
  var _busy = false;

  @override
  void dispose() {
    _urlController.dispose();
    _pasteController.dispose();
    _labelController.dispose();
    super.dispose();
  }

  void _showPreview(String content) {
    setState(() {
      _error = null;
      _rawContent = content;
      try {
        _format = detectFormat(content);
        _preview = parseConfig(content);
        if (_preview!.profile.nodes.isEmpty) {
          _error = _l10n.universalImportNoNodes;
        }
      } catch (e) {
        _preview = null;
        _error = _l10n.universalImportParseFailed(compactError(e));
      }
    });
  }

  Future<void> _loadFromUrl() async {
    final url = _urlController.text.trim();
    if (url.isEmpty) {
      setState(() => _error = _l10n.universalImportUrlEmpty);
      return;
    }
    setState(() => _busy = true);
    try {
      final response = await request.getFileResponseForUrl(url);
      final bytes = decompressUnlabeled(response.data ?? Uint8List(0));
      _showPreview(utf8.decode(bytes, allowMalformed: true));
    } catch (e) {
      setState(() {
        _preview = null;
        _error = _l10n.universalImportDownloadFailed(compactError(e));
      });
    } finally {
      setState(() => _busy = false);
    }
  }

  Future<void> _loadFromFile() async {
    final platformFile = await globalState.safeRun(picker.pickerFile);
    if (platformFile == null) return;
    try {
      final bytes = await platformFile.readBytes();
      _showPreview(utf8.decode(bytes, allowMalformed: true));
    } catch (e) {
      setState(() {
        _preview = null;
        _error = _l10n.universalImportFileReadFailed(compactError(e));
      });
    }
  }

  String _previewText(IrParseResult preview) {
    final separator = _l10n.universalImportListSeparator;
    final unsupported = preview.unsupported.isEmpty
        ? ''
        : _l10n.universalImportUnsupportedSuffix(
            preview.unsupported.join(separator),
          );
    final skipped = preview.skipped.isEmpty
        ? ''
        : _l10n.universalImportSkippedSuffix(preview.skipped.join(separator));
    final native = _format == ConfigFormat.singbox
        ? _l10n.universalImportNativeNote
        : '';
    return '${_l10n.universalImportDetected(_format?.name ?? '', preview.profile.nodes.length)}'
        '$unsupported$skipped$native';
  }

  Future<void> _confirm() async {
    final preview = _preview;
    if (preview == null || preview.profile.nodes.isEmpty) {
      setState(() => _error = _l10n.universalImportNoNodesToImport);
      return;
    }
    setState(() => _busy = true);
    try {
      final label = _labelController.text.trim().isEmpty
          ? _l10n.universalImportDefaultLabel
          : _labelController.text.trim();
      final Profile saved;
      if (_format == ConfigFormat.singbox) {
        saved = await ref
            .read(profilesActionProvider.notifier)
            .addNativeSingBoxProfile(label, _rawContent);
      } else {
        final yamlText = yaml.encode(
          applyTemplate(preview.profile.toClashMap(), _templateId),
        );
        saved = await ref
            .read(profilesActionProvider.notifier)
            .addUniversalProfile(label, yamlText);
      }
      if (!mounted) return;
      final degradations = await scanAndStoreSingBoxDegradations(
        ref.read(singBoxDegradationStoreProvider),
        saved.id,
      );
      ref.invalidate(profileDegradationsProvider(saved.id));
      var viewList = false;
      if (degradations != null && degradations.isNotEmpty && mounted) {
        viewList =
            await showSingBoxImportSummary(context, degradations.length) ??
            false;
      }
      if (!mounted) return;
      globalState.navigatorKey.currentState?.popUntil((route) => route.isFirst);
      ref.read(currentPageLabelProvider.notifier).toProfiles();
      unawaited(
        ref.read(profilesActionProvider.notifier).announceImported(saved),
      );
      if (viewList) {
        final homeContext = globalState.navigatorKey.currentContext;
        if (homeContext != null && homeContext.mounted) {
          unawaited(
            BaseNavigator.push(
              homeContext,
              SingBoxDegradationsView(profile: saved),
            ),
          );
        }
      }
    } catch (e) {
      commonPrint.log(
        'universal import failed: ${compactError(e)}',
        logLevel: LogLevel.warning,
      );
      setState(() => _error = _l10n.universalImportFailed(compactError(e)));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _exportSingBox() async {
    final preview = _preview;
    if (preview == null) return;
    setState(() => _busy = true);
    try {
      final SingBoxRenderResult rendered = renderSingBox(
        preview.profile,
        secret: generateSingBoxSecret(),
      );
      final bytes = Uint8List.fromList(
        utf8.encode(json.encode(rendered.config)),
      );
      final uri = await picker.saveFile('kfusion-singbox.json', bytes);
      if (!mounted) return;
      setState(() {
        _exportMessage = uri == null
            ? _l10n.universalImportExportCancelled
            : '${_l10n.universalImportExportSaved(uri)}'
                  '${rendered.unsupported.isEmpty ? '' : _l10n.universalImportUntranslatedSuffix(rendered.unsupported.join(_l10n.universalImportListSeparator))}';
      });
    } catch (e) {
      if (mounted) {
        setState(
          () => _exportMessage = _l10n.universalImportExportFailed(
            compactError(e),
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.haraPalette;
    final l10n = context.appLocalizations;
    final preview = _preview;
    final currentTemplate = routingTemplates.firstWhere(
      (template) => template.id == _templateId,
      orElse: () => kfusionDefaultTemplate,
    );
    return CommonScaffold(
      title: l10n.universalImportTitle,
      body: LayoutBuilder(
        builder: (context, constraints) {
          final side = math.max(
            HaraSpace.pageInset,
            (constraints.maxWidth - HaraSpace.contentMaxWidth) / 2,
          );
          return ListView(
            padding: EdgeInsets.symmetric(
              horizontal: side,
            ).copyWith(top: context.contentTopPadding, bottom: 16),
            children: [
              Text(
                l10n.universalImportTitle,
                style: HaraText.pageTitle(context, palette.ink),
              ),
              const SizedBox(height: 6),
              Text(
                l10n.universalImportSubtitle,
                style: HaraText.statusNode(context, palette.sub),
              ),

              if (_busy) ...[
                const SizedBox(height: 16),
                Row(
                  children: [
                    const CommonCircleLoading(size: 20),
                    const SizedBox(width: 8),
                    Text(
                      l10n.importingProfile,
                      style: HaraText.statusNode(context, palette.sub),
                    ),
                  ],
                ),
              ],
              if (_error != null) ...[
                const SizedBox(height: 16),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    GlyphIcon(AppGlyphs.error, size: 16, color: palette.danger),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        _error!,
                        style: HaraText.statusNode(context, palette.danger),
                      ),
                    ),
                  ],
                ),
              ],
              const SizedBox(height: HaraSpace.groupGap),
              _HaraSection(
                rows: [
                  _HaraSourceRow(
                    title: l10n.universalImportFromUrl,
                    subtitle: l10n.universalImportFromUrlDesc,
                    actionLabel: l10n.universalImportDownloadParse,
                    onTap: _busy ? null : _loadFromUrl,
                  ),
                  _HaraWell(
                    child: TextField(
                      controller: _urlController,
                      keyboardType: TextInputType.url,
                      autocorrect: false,
                      style: HaraText.payload(context, palette.ink),
                      decoration: InputDecoration.collapsed(
                        border: const NoInputBorder(),
                        hintText: 'https://…',
                        hintStyle: HaraText.payload(context, palette.dim),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: HaraSpace.groupGap),
              _HaraSection(
                rows: [
                  _HaraSourceRow(
                    title: l10n.universalImportFromFile,
                    subtitle: l10n.universalImportFromFileDesc,
                    actionLabel: l10n.universalImportPickFile,
                    onTap: _busy ? null : _loadFromFile,
                  ),
                ],
              ),
              const SizedBox(height: HaraSpace.groupGap),
              _HaraSection(
                rows: [
                  _HaraSourceRow(
                    title: l10n.universalImportFromPaste,
                    subtitle: l10n.universalImportFromPasteDesc,
                    actionLabel: l10n.universalImportParseText,
                    onTap: _busy
                        ? null
                        : () => _showPreview(_pasteController.text),
                  ),
                  _HaraWell(
                    child: TextField(
                      controller: _pasteController,
                      minLines: 4,
                      maxLines: null,
                      autocorrect: false,
                      style: HaraText.payload(context, palette.ink),
                      decoration: InputDecoration.collapsed(
                        border: const NoInputBorder(),
                        hintText: l10n.universalImportPasteHint,
                        hintStyle: HaraText.payload(context, palette.dim),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: HaraSpace.groupGap),
              _HaraSection(
                rows: [
                  _HaraFieldRow(
                    title: l10n.universalImportNameLabel,
                    child: FormRowTextField(
                      controller: _labelController,
                      hintText: l10n.universalImportDefaultLabel,
                    ),
                  ),
                  _HaraFieldRow(
                    title: l10n.universalImportTemplateLabel,
                    child: CommonPopupBox(
                      targetBuilder: (open) => InkWell(
                        customBorder: AppShape.none,
                        onTap: open,
                        child: MinTapTarget(
                          alignment: Alignment.centerRight,
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                routingTemplateLabel(l10n, currentTemplate),
                                style: HaraText.nodeName(
                                  context,
                                  palette.ink,
                                  current: false,
                                ),
                              ),
                              const SizedBox(width: 4),
                              GlyphIcon(AppGlyphs.picker, color: palette.sub),
                            ],
                          ),
                        ),
                      ),
                      popupBuilder: (_) => CommonPopupMenu(
                        items: [
                          for (final template in routingTemplates)
                            CommonPopupMenuItem(
                              label: routingTemplateLabel(l10n, template),
                              checked: template.id == _templateId,
                              onPressed: () =>
                                  setState(() => _templateId = template.id),
                            ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              if (preview != null) ...[
                const SizedBox(height: HaraSpace.groupGap),
                _HaraSection(
                  title: l10n.universalImportPreviewTitle,
                  rows: [
                    _HaraWell(
                      child: Text(
                        _previewText(preview),
                        style: HaraText.payload(context, palette.sub),
                      ),
                    ),
                    if (_exportMessage != null)
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 15),
                        child: Text(
                          _exportMessage!,
                          style: HaraText.statusNode(context, palette.sub),
                        ),
                      ),
                  ],
                ),
                if (system.isAndroid) ...[
                  const SizedBox(height: 12),
                  Text(
                    l10n.universalImportAndroidNote,
                    style: HaraText.profileMeta(context, palette.dim),
                  ),
                ],
                const SizedBox(height: 30),
                _HaraPrimaryAction(
                  label: l10n.universalImportConfirm,
                  onTap: _busy ? null : _confirm,
                ),
                const SizedBox(height: 18),
                _HaraTextAction(
                  label: l10n.universalImportExportSingBox,
                  onTap: _busy ? null : _exportSingBox,
                ),
              ] else ...[
                const SizedBox(height: 30),
                Text(
                  l10n.universalImportConfirm,
                  style: HaraText.action(context, palette.dim),
                ),
                const SizedBox(height: 8),
                Text(
                  l10n.universalImportConfirmHint,
                  style: HaraText.profileMeta(context, palette.dim),
                ),
              ],
            ],
          );
        },
      ),
    );
  }
}

/// One import section: an optional small section title over hairline rows.
class _HaraSection extends StatelessWidget {
  const _HaraSection({this.title, required this.rows});

  final String? title;
  final List<Widget> rows;

  @override
  Widget build(BuildContext context) {
    final palette = context.haraPalette;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (title != null) ...[
          Text(title!, style: HaraText.sectionTitle(context, palette.dim)),
          const SizedBox(height: HaraSpace.sectionTitleGap),
        ],
        HaraHairline(color: palette.line),
        for (final (index, row) in rows.indexed) ...[
          row,
          if (index < rows.length - 1) HaraHairline(color: palette.line),
        ],
        HaraHairline(color: palette.line),
      ],
    );
  }
}

class _HaraSourceRow extends StatelessWidget {
  const _HaraSourceRow({
    required this.title,
    required this.subtitle,
    required this.actionLabel,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final String actionLabel;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final palette = context.haraPalette;
    final enabled = onTap != null;
    return InkWell(
      customBorder: AppShape.none,
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 15),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: HaraText.nodeName(
                      context,
                      palette.ink,
                      current: false,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    subtitle,
                    style: HaraText.profileMeta(context, palette.sub),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            _HaraUnderlinedAction(
              label: actionLabel,
              color: enabled ? palette.ink : palette.dim,
            ),
          ],
        ),
      ),
    );
  }
}

class _HaraFieldRow extends StatelessWidget {
  const _HaraFieldRow({required this.title, required this.child});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final palette = context.haraPalette;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 15),
      child: Row(
        children: [
          Text(
            title,
            style: HaraText.nodeName(context, palette.ink, current: false),
          ),
          const SizedBox(width: 16),
          Expanded(child: child),
        ],
      ),
    );
  }
}

/// The primary action reading: ink text over a 1.2 ink underline.
class _HaraUnderlinedAction extends StatelessWidget {
  const _HaraUnderlinedAction({required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return IntrinsicWidth(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(label, style: HaraText.action(context, color)),
          const SizedBox(height: 5),
          Container(height: 1.2, color: color),
        ],
      ),
    );
  }
}

class _HaraPrimaryAction extends StatelessWidget {
  const _HaraPrimaryAction({required this.label, required this.onTap});

  final String label;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final palette = context.haraPalette;
    return Align(
      alignment: Alignment.centerLeft,
      child: InkWell(
        customBorder: AppShape.none,
        onTap: onTap,
        child: MinTapTarget(
          alignment: Alignment.centerLeft,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: _HaraUnderlinedAction(
              label: label,
              color: onTap == null ? palette.dim : palette.ink,
            ),
          ),
        ),
      ),
    );
  }
}

class _HaraTextAction extends StatelessWidget {
  const _HaraTextAction({required this.label, required this.onTap});

  final String label;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final palette = context.haraPalette;
    return Align(
      alignment: Alignment.centerLeft,
      child: InkWell(
        customBorder: AppShape.none,
        onTap: onTap,
        child: MinTapTarget(
          alignment: Alignment.centerLeft,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: Text(
              label,
              style: HaraText.action(
                context,
                onTap == null ? palette.dim : palette.sub,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// A payload well: hairlines on all four sides, no fill, mono text inside.
class _HaraWell extends StatelessWidget {
  const _HaraWell({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final palette = context.haraPalette;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: DecoratedBox(
        decoration: BoxDecoration(
          border: Border.all(color: palette.line, width: 0.7),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          child: child,
        ),
      ),
    );
  }
}
