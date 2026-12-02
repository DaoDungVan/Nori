import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';
import '../../../theme/leaf_colors.dart';
import '../../home/widgets/leaf/leaf_shape.dart';

/// A small Nori showing one of the five moods.
class MoodFace extends StatelessWidget {
  const MoodFace({
    required this.level,
    required this.selected,
    this.size = 44,
    super.key,
  });

  /// 1 is very bad, 5 very good.
  final int level;
  final bool selected;
  final double size;

  @override
  Widget build(BuildContext context) {
    final tones = LeafColors.of(context);
    return CustomPaint(
      size: Size.square(size),
      painter: _FacePainter(
        level: level,
        fill: selected ? AppColors.mint : tones.remaining.empty,
        ink: selected ? AppColors.ink : tones.outline,
      ),
    );
  }
}

class _FacePainter extends CustomPainter {
  const _FacePainter({
    required this.level,
    required this.fill,
    required this.ink,
  });

  final int level;
  final Color fill;
  final Color ink;

  @override
  void paint(Canvas canvas, Size size) {
    const stage = LeafShape.stage;
    final scale = size.height / stage.height;
    canvas
      ..translate((size.width - stage.width * scale) / 2, 0)
      ..scale(scale)
      ..translate(-stage.left, -stage.top)
      ..drawPath(LeafShape.path, Paint()..color = fill)
      ..drawPath(LeafShape.path, _line(26));

    // Thick strokes, so that the face still reads at this size.
    final line = _line(30);
    for (final x in const [390.0, 590.0]) {
      if (level == 5) {
        canvas.drawPath(
          Path()
            ..moveTo(x - 34, 555)
            ..quadraticBezierTo(x, 500, x + 34, 555),
          line,
        );
      } else {
        canvas.drawCircle(Offset(x, 540), 32, Paint()..color = ink);
      }
    }
    // Brows raised towards the middle, only at the lowest.
    if (level == 1) {
      canvas
        ..drawLine(const Offset(345, 478), const Offset(425, 448), line)
        ..drawLine(const Offset(555, 448), const Offset(635, 478), line);
    }
    final bend = switch (level) {
      1 => -75.0,
      2 => -40.0,
      3 => 0.0,
      4 => 55.0,
      _ => 90.0,
    };
    final y = 660 - bend / 3;
    canvas.drawPath(
      Path()
        ..moveTo(430, y)
        ..quadraticBezierTo(490, y + bend, 550, y),
      line,
    );
  }

  Paint _line(double width) => Paint()
    ..color = ink
    ..style = PaintingStyle.stroke
    ..strokeWidth = width
    ..strokeCap = StrokeCap.round
    ..strokeJoin = StrokeJoin.round;

  @override
  bool shouldRepaint(_FacePainter old) =>
      old.level != level || old.fill != fill || old.ink != ink;
}
