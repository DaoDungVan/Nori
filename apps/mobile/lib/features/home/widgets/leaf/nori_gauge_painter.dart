import 'package:flutter/rendering.dart';

import '../../../../theme/app_colors.dart';
import '../../../../theme/leaf_colors.dart';
import '../../../nutrition/over_target.dart';
import 'leaf_scene.dart';
import 'leaf_shape.dart';
import 'water_painting.dart';

/// The leaf, its water and the mascot's face, in the units of the logo.
class NoriGaugePainter extends CustomPainter {
  NoriGaugePainter({
    required this.scene,
    required this.tone,
    required this.outline,
    required this.dark,
    this.mood = OverLevel.none,
  }) : super(repaint: scene);

  final LeafScene scene;
  final LeafTone tone;
  final Color outline;
  final bool dark;

  /// How far over the day is; the face follows it.
  final OverLevel mood;

  static double widthFor(double height) =>
      height * LeafShape.stage.width / LeafShape.stage.height;

  @override
  void paint(Canvas canvas, Size size) {
    const stage = LeafShape.stage;
    canvas
      ..scale(size.width / stage.width, size.height / stage.height)
      ..translate(-stage.left, -stage.top)
      ..save()
      ..clipPath(LeafShape.path)
      ..drawPath(LeafShape.path, Paint()..color = tone.empty);
    if (scene.level > 0.004) WaterPainting(scene, tone).paint(canvas);
    canvas.restore();
    _veins(canvas);
    _face(canvas);
    canvas.drawPath(LeafShape.path, _line(outline, 20));
  }

  void _veins(Canvas canvas) {
    final veins = Path()
      ..moveTo(478, 512)
      ..cubicTo(490, 440, 525, 370, 572, 306)
      ..moveTo(493, 318)
      ..cubicTo(498, 345, 506, 372, 514, 398)
      ..moveTo(508, 450)
      ..cubicTo(540, 420, 572, 392, 605, 377);
    canvas.drawPath(veins, _line(AppColors.teal, 19));
  }

  void _face(Canvas canvas) {
    // Ink is lost on the dark empty leaf, so the face turns light up there.
    final ink = dark && scene.level < 0.35
        ? AppColors.nightText
        : AppColors.ink;
    for (final x in const [345.0, 623.0]) {
      canvas.drawOval(
        Rect.fromCenter(center: Offset(x, 617), width: 60, height: 44),
        Paint()..color = AppColors.mint,
      );
    }
    for (final x in const [380.0, 588.0]) {
      canvas.drawOval(
        Rect.fromCenter(center: Offset(x, 561), width: 44, height: 56),
        Paint()..color = ink,
      );
    }
    _mouth(canvas, ink);
  }

  /// Further over, Nori looks more concerned for you; never cross or crying,
  /// so that it does not read as blame.
  void _mouth(Canvas canvas, Color ink) {
    final line = _line(ink, 19);
    switch (mood) {
      case OverLevel.none:
        canvas.drawPath(
          Path()
            ..moveTo(443, 603)
            ..cubicTo(455, 631, 506, 631, 518, 603),
          line,
        );
      case OverLevel.slight:
        canvas.drawLine(const Offset(454, 620), const Offset(510, 620), line);
      case OverLevel.clear:
        canvas.drawOval(
          Rect.fromCenter(
            center: const Offset(482, 626),
            width: 36,
            height: 44,
          ),
          Paint()..color = ink,
        );
      case OverLevel.high:
        canvas
          ..drawPath(
            Path()
              ..moveTo(448, 636)
              ..quadraticBezierTo(481, 600, 514, 636),
            line,
          )
          // Brows raised towards the middle.
          ..drawLine(const Offset(350, 520), const Offset(404, 498), line)
          ..drawLine(const Offset(564, 498), const Offset(618, 520), line);
    }
  }

  Paint _line(Color color, double width) => Paint()
    ..color = color
    ..style = PaintingStyle.stroke
    ..strokeWidth = width
    ..strokeCap = StrokeCap.round
    ..strokeJoin = StrokeJoin.round;

  @override
  bool shouldRepaint(NoriGaugePainter old) =>
      old.scene != scene ||
      old.tone != tone ||
      old.outline != outline ||
      old.dark != dark ||
      old.mood != mood;
}
