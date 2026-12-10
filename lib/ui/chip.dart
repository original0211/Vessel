import 'package:kfusion/ui/hara.dart';
import 'package:kfusion/ui/context.dart';
import 'package:kfusion/ui/icons/icons.dart';
import 'package:kfusion/ui/measure.dart';
import 'package:kfusion/ui/shape.dart';
import 'package:kfusion/ui/surface.dart';
import 'package:kfusion/ui/typography.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/rendering.dart';

/// A neutral chip: the raised surface at the pill corner under variant text.
/// Chips mark, they do not carry structure — a status takes a [TonalChip]
/// in its semantic container colour, as `RecordLabel` does, and selection
/// is a `SelectionCheck` or `SelectionBadge`, never a chip's fill.
class CommonChip extends StatelessWidget {
  final String label;
  final VoidCallback? onDeleted;

  const CommonChip({super.key, required this.label, this.onDeleted});

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;
    final foregroundColor = colorScheme.onSurfaceVariant;
    final content = Padding(
      padding: EdgeInsets.only(
        left: 8,
        right: onDeleted != null ? 6 : 8,
        top: 3,
        bottom: 3,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: 4,
        children: [
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTextStyle.caption1
                  .of(context, emphasized: true)
                  .copyWith(color: foregroundColor),
            ),
          ),
          if (onDeleted != null)
            GlyphIcon(AppGlyphs.close, size: 14, color: foregroundColor),
        ],
      ),
    );
    final pill = Material(
      color: context.raisedSurfaceLevel.colorOf(colorScheme),
      shape: AppShape.full,
      clipBehavior: Clip.antiAlias,
      child: content,
    );
    if (onDeleted == null) return pill;
    // The pill visual centres in the delete hit target's layout height.
    final hit = AppTapTarget.minOf(context);
    final extra = (hit - 14) / 2 - 6;
    return Padding(
      padding: EdgeInsets.only(right: extra > 0 ? extra : 0),
      child: SizedBox(
        height: hit,
        child: Stack(
          alignment: Alignment.center,
          clipBehavior: Clip.none,
          children: [
            pill,
            Positioned(
              right: 6 - (hit - 14) / 2,
              top: 0,
              bottom: 0,
              width: hit,
              child: Material(
                type: MaterialType.transparency,
                child: InkWell(
                  onTap: onDeleted,
                  customBorder: AppShape.circle,
                  focusColor: focusWashColor(context.haraPalette),
                  child: SizedBox.square(dimension: hit),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class TonalChip extends StatelessWidget {
  final String label;
  final Color color;
  final Color foregroundColor;
  final VoidCallback? onPressed;

  const TonalChip({
    super.key,
    required this.label,
    required this.color,
    required this.foregroundColor,
    this.onPressed,
  });

  static const _padding = EdgeInsets.symmetric(horizontal: 6, vertical: 1);

  static double widthOf(BuildContext context, String label) =>
      chipLabelWidth(context, label) + _padding.horizontal;

  @override
  Widget build(BuildContext context) {
    final style = AppTextStyle.caption1
        .of(context, emphasized: true)
        .copyWith(color: foregroundColor);
    final content = Padding(
      padding: _padding,
      child: _CapCentered(
        fontSize: style.fontSize!,
        child: Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: style,
        ),
      ),
    );
    if (onPressed == null) {
      return Material(
        color: color,
        shape: AppShape.full,
        clipBehavior: Clip.antiAlias,
        child: content,
      );
    }
    final hit = AppTapTarget.minOf(context);
    return Material(
      type: MaterialType.transparency,
      child: InkWell(
        onTap: onPressed,
        customBorder: AppShape.full,
        child: ConstrainedBox(
          constraints: BoxConstraints(minWidth: hit, minHeight: hit),
          child: Center(
            widthFactor: 1,
            heightFactor: 1,
            child: Material(
              color: color,
              shape: AppShape.full,
              clipBehavior: Clip.antiAlias,
              child: content,
            ),
          ),
        ),
      ),
    );
  }
}

/// A font's ascent outweighs its descent, so a centered line box sits low.
class _CapCentered extends SingleChildRenderObjectWidget {
  static const _capHeightPerEm = 0.7;

  final double fontSize;

  const _CapCentered({required this.fontSize, required super.child});

  double _capHeight(BuildContext context) =>
      MediaQuery.textScalerOf(context).scale(fontSize) * _capHeightPerEm;

  @override
  _RenderCapCentered createRenderObject(BuildContext context) =>
      _RenderCapCentered(_capHeight(context));

  @override
  void updateRenderObject(
    BuildContext context,
    _RenderCapCentered renderObject,
  ) {
    renderObject.capHeight = _capHeight(context);
  }
}

class _RenderCapCentered extends RenderShiftedBox {
  _RenderCapCentered(this._capHeight) : super(null);

  double _capHeight;

  set capHeight(double value) {
    if (_capHeight == value) {
      return;
    }
    _capHeight = value;
    markNeedsLayout();
  }

  double _shift(Size size, double alphabeticBaseline) =>
      (size.height + _capHeight) / 2 - alphabeticBaseline;

  @override
  Size computeDryLayout(covariant BoxConstraints constraints) =>
      child?.getDryLayout(constraints) ?? constraints.smallest;

  @override
  double? computeDryBaseline(
    covariant BoxConstraints constraints,
    TextBaseline baseline,
  ) {
    final child = this.child;
    if (child == null) {
      return null;
    }
    final alphabetic = child.getDryBaseline(
      constraints,
      TextBaseline.alphabetic,
    );
    final result = child.getDryBaseline(constraints, baseline);
    if (alphabetic == null || result == null) {
      return null;
    }
    return result + _shift(child.getDryLayout(constraints), alphabetic);
  }

  @override
  void performLayout() {
    final child = this.child;
    if (child == null) {
      size = constraints.smallest;
      return;
    }
    child.layout(constraints, parentUsesSize: true);
    size = child.size;
    final baseline = child.getDistanceToBaseline(TextBaseline.alphabetic)!;
    (child.parentData! as BoxParentData).offset = Offset(
      0,
      _shift(size, baseline),
    );
  }
}

double chipLabelWidth(BuildContext context, String label) =>
    MeasureScope.of(context)
        .computeTextSize(
          Text(
            label,
            style: AppTextStyle.caption1.of(context, emphasized: true),
          ),
        )
        .width;

class MetaChip extends StatelessWidget {
  final String label;
  final Color? color;

  const MetaChip({super.key, required this.label, this.color});

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;
    return DecoratedBox(
      decoration: ShapeDecoration(
        color: context.raisedSurfaceLevel.colorOf(colorScheme),
        shape: AppShape.full,
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
        child: Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: AppTextStyle.caption2
              .of(context, emphasized: true)
              .copyWith(color: color ?? colorScheme.onSurfaceVariant),
        ),
      ),
    );
  }
}
