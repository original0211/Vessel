import 'package:kfusion/ui/hara.dart';
import 'package:kfusion/ui/icons/icons.dart';
import 'package:material_ui/material_ui.dart';

// The A loading reading (spec 2.5): an ink segment travelling a hairline
// track. No ring, no gradient; the motion of the segment alone says "working".
class CommonCircleLoading extends StatefulWidget {
  const CommonCircleLoading({
    super.key,
    this.size,
    this.color,
    this.semanticLabel,
  });

  const CommonCircleLoading.page({super.key, this.color, this.semanticLabel})
    : size = 48;

  final double? size;
  final Color? color;
  final String? semanticLabel;

  @override
  State<CommonCircleLoading> createState() => _CommonCircleLoadingState();
}

class _CommonCircleLoadingState extends State<CommonCircleLoading>
    with SingleTickerProviderStateMixin {
  static const _travelDuration = Duration(milliseconds: 1400);

  late final AnimationController _travel;
  late final Animation<double> _position;

  @override
  void initState() {
    super.initState();
    _travel = AnimationController(vsync: this, duration: _travelDuration)
      ..repeat();
    _position = CurvedAnimation(parent: _travel, curve: Curves.easeInOut);
  }

  @override
  void dispose() {
    _travel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final side = widget.size ?? IconTheme.of(context).size ?? Glyph.size;
    final palette = context.haraPalette;
    return Semantics(
      label: widget.semanticLabel,
      child: RepaintBoundary(
        child: CustomPaint(
          size: Size.square(side),
          painter: _LineProgressPainter(
            position: _position,
            trackColor: palette.line,
            segmentColor: widget.color ?? palette.ink,
          ),
        ),
      ),
    );
  }
}

class _LineProgressPainter extends CustomPainter {
  _LineProgressPainter({
    required this.position,
    required this.trackColor,
    required this.segmentColor,
  }) : super(repaint: position);

  static const _trackWidth = 0.7;
  static const _segmentWidth = 1.2;
  static const _segmentSpan = 0.36;

  final Animation<double> position;
  final Color trackColor;
  final Color segmentColor;

  @override
  void paint(Canvas canvas, Size size) {
    final midY = size.height / 2;
    canvas.drawLine(
      Offset(0, midY),
      Offset(size.width, midY),
      Paint()
        ..color = trackColor
        ..strokeWidth = _trackWidth,
    );
    final segmentLength = size.width * _segmentSpan;
    final left = (size.width + segmentLength) * position.value - segmentLength;
    canvas
      ..save()
      ..clipRect(Offset.zero & size)
      ..drawLine(
        Offset(left, midY),
        Offset(left + segmentLength, midY),
        Paint()
          ..color = segmentColor
          ..strokeWidth = _segmentWidth,
      )
      ..restore();
  }

  @override
  bool shouldRepaint(_LineProgressPainter oldDelegate) {
    return oldDelegate.position != position ||
        oldDelegate.trackColor != trackColor ||
        oldDelegate.segmentColor != segmentColor;
  }
}
