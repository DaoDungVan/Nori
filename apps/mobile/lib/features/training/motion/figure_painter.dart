import 'package:flutter/material.dart';

import 'pose.dart';

/// The body, and around it whatever the movement uses.
class FigurePainter extends CustomPainter {
  FigurePainter({
    required this.motion,
    required this.t,
    required this.ghost,
    required this.body,
    required this.ground,
  }) : super(repaint: t);

  /// The box the poses are given in, with room above raised hands.
  static const _box = Size(120, 90);
  static const _headroom = 12.0;

  final Motion motion;
  final Animation<double> t;
  final bool ghost;
  final Color body;
  final Color ground;

  @override
  void paint(Canvas canvas, Size size) {
    final scale = (size.width / _box.width) < (size.height / _box.height)
        ? size.width / _box.width
        : size.height / _box.height;
    canvas
      ..translate(
        (size.width - _box.width * scale) / 2,
        (size.height - _box.height * scale) / 2,
      )
      ..scale(scale)
      ..translate(0, _headroom);

    final floor = Paint()
      ..color = ground
      ..strokeWidth = 1.5
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(const Offset(8, 75.5), const Offset(112, 75.5), floor);
    if (motion.wallAt case final x?) {
      canvas.drawLine(Offset(x, 0), Offset(x, 75.5), floor);
    }

    final gear = Paint()
      ..color = ground
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.5
      ..strokeCap = StrokeCap.round;
    for (final (from, to) in motion.lines) {
      canvas.drawLine(from, to, gear);
    }
    for (final (centre, radius) in motion.rings) {
      canvas.drawCircle(centre, radius, gear);
    }

    if (ghost) _draw(canvas, motion.start, 0.2);
    final now = motion.at(t.value);
    _draw(canvas, now, 1);
    _drawHeld(canvas, now, gear);
  }

  /// What moves with the body.
  void _drawHeld(Canvas canvas, Pose pose, Paint gear) {
    final solid = Paint()..color = body;
    if (motion.cableFrom case final anchor?) {
      canvas.drawLine(anchor, pose.hand, gear);
    }
    if (motion.weight) {
      canvas
        ..drawCircle(pose.hand, 6, gear..color = body)
        ..drawCircle(pose.hand, 2, solid);
    }
    if (motion.plate) {
      final push = pose.foot - pose.hip;
      final across = Offset(-push.dy, push.dx) / push.distance * 9;
      final centre = pose.foot + push / push.distance * 4;
      canvas.drawLine(centre - across, centre + across, gear);
    }
    if (motion.racket) {
      final arm = pose.hand - pose.elbow;
      final along = arm / arm.distance;
      canvas
        ..drawLine(pose.hand, pose.hand + along * 7, gear)
        ..drawCircle(pose.hand + along * 12, 5, gear);
    }
    if (motion.ball case (final from, final to)?) {
      canvas.drawCircle(Offset.lerp(from, to, t.value)!, 4.5, solid);
    }
    if (motion.rope case (final from, final to)?) {
      final far = pose.farHand ?? pose.hand;
      final rope = Path()
        ..moveTo(pose.hand.dx, pose.hand.dy)
        ..quadraticBezierTo(60, from + (to - from) * t.value, far.dx, far.dy);
      canvas.drawPath(rope, gear);
    }
  }

  void _draw(Canvas canvas, Pose pose, double opacity) {
    Paint limb(double strength) => Paint()
      ..color = body.withValues(alpha: opacity * strength)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 6
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    void chain(List<Offset?> points, Paint paint) {
      if (points.contains(null)) return;
      final path = Path()..moveTo(points.first!.dx, points.first!.dy);
      for (final point in points.skip(1)) {
        path.lineTo(point!.dx, point.dy);
      }
      canvas.drawPath(path, paint);
    }

    final far = limb(motion.front ? 1 : 0.45);
    chain([pose.shoulder, pose.farElbow, pose.farHand], far);
    chain([pose.hip, pose.farKnee, pose.farFoot], far);
    final near = limb(1);
    chain([pose.shoulder, pose.hip], limb(1)..strokeWidth = 8);
    chain([pose.hip, pose.knee, pose.foot], near);
    chain([pose.shoulder, pose.elbow, pose.hand], near);
    canvas.drawCircle(
      pose.head,
      6,
      Paint()..color = body.withValues(alpha: opacity),
    );
  }

  @override
  bool shouldRepaint(FigurePainter old) =>
      old.motion != motion || old.body != body || old.ghost != ghost;
}
