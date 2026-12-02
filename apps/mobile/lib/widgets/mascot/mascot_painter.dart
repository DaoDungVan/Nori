import 'dart:math' as math;

import 'package:flutter/rendering.dart';

import '../../theme/app_colors.dart';
import 'mascot_pose.dart';

/// Draws the Nori leaf in the coordinates of the 1024×1024 logo, one part at a
/// time so that each part can move on its own.
class MascotPainter extends CustomPainter {
  const MascotPainter(this.pose);

  final MascotPose pose;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.scale(size.width / 1024, size.height / 1024);
    _shadow(canvas);

    canvas.translate(0, -pose.lift);
    _limb(canvas, const Offset(405, 808), 96, 112, 0.35);
    _limb(canvas, const Offset(585, 810), 96, 112, -0.35);

    // Breathing squashes the upper body around the point where it stands.
    canvas.translate(512, 810);
    canvas.scale(1 - pose.breathe * 0.012, 1 + pose.breathe * 0.018);
    canvas.translate(-512, -810);

    _limb(canvas, const Offset(258, 640), 112, 88, -0.35);
    if (!pose.raised) _wavingArm(canvas);
    _body(canvas);
    _face(canvas);
    // Held up in front of the body, where it cannot be missed.
    if (pose.raised) _raisedArm(canvas);
  }

  void _shadow(Canvas canvas) {
    final shrink = 1 - (pose.lift / 220).clamp(0.0, 0.5);
    canvas.drawOval(
      Rect.fromCenter(
        center: const Offset(500, 900),
        width: 400 * shrink,
        height: 42 * shrink,
      ),
      Paint()..color = AppColors.ink.withValues(alpha: 0.12),
    );
  }

  void _limb(
    Canvas canvas,
    Offset centre,
    double width,
    double height,
    double angle,
  ) {
    canvas.save();
    canvas.translate(centre.dx, centre.dy);
    canvas.rotate(angle);
    final oval = Rect.fromCenter(
      center: Offset.zero,
      width: width,
      height: height,
    );
    canvas.drawOval(oval, Paint()..color = AppColors.limb);
    canvas.drawOval(oval, _line(AppColors.ink, 20));
    canvas.restore();
  }

  /// The right arm swings up around its shoulder.
  void _wavingArm(Canvas canvas) {
    const shoulder = Offset(735, 600);
    canvas.save();
    canvas.translate(shoulder.dx, shoulder.dy + 40);
    canvas.rotate(-pose.wave * math.pi / 3);
    canvas.translate(-shoulder.dx, -shoulder.dy - 40);
    _limb(canvas, const Offset(766, 654), 112, 88, 0.35);
    canvas.restore();
  }

  /// An arm bent upwards with an open hand; the forearm swings at the elbow.
  void _raisedArm(Canvas canvas) {
    const shoulder = Offset(748, 640);
    const elbow = Offset(850, 590);
    final angle = -math.pi * 0.46 + pose.wave * math.pi / 8;
    final hand = elbow + Offset.fromDirection(angle, 145);
    final arm = Path()
      ..moveTo(shoulder.dx, shoulder.dy)
      ..quadraticBezierTo(822, 634, elbow.dx, elbow.dy)
      ..lineTo(hand.dx, hand.dy);
    canvas
      ..drawPath(arm, _line(AppColors.ink, 78))
      ..drawCircle(hand, 66, Paint()..color = AppColors.ink)
      ..drawPath(arm, _line(AppColors.limb, 40))
      ..drawCircle(hand, 47, Paint()..color = AppColors.limb);
  }

  void _body(Canvas canvas) {
    final body = Path()
      ..moveTo(670, 134)
      ..cubicTo(690, 128, 695, 142, 695, 165)
      ..cubicTo(702, 270, 784, 330, 786, 485)
      ..cubicTo(790, 665, 660, 810, 495, 810)
      ..cubicTo(350, 810, 262, 705, 262, 575)
      ..cubicTo(262, 410, 370, 290, 520, 208)
      ..cubicTo(590, 172, 645, 140, 670, 134)
      ..close();
    canvas.drawPath(body, Paint()..color = AppColors.mint);

    final shade = Path()
      ..moveTo(690, 130)
      ..lineTo(566, 312)
      ..cubicTo(600, 290, 640, 264, 660, 265)
      ..cubicTo(678, 268, 678, 292, 692, 322)
      ..cubicTo(728, 402, 782, 470, 750, 625)
      ..lineTo(830, 560)
      ..lineTo(830, 130)
      ..close();
    canvas.save();
    canvas.clipPath(body);
    canvas.drawPath(shade, Paint()..color = AppColors.teal);
    canvas.restore();

    final veins = Path()
      ..moveTo(478, 512)
      ..cubicTo(490, 440, 525, 370, 572, 306)
      ..moveTo(493, 318)
      ..cubicTo(498, 345, 506, 372, 514, 398)
      ..moveTo(508, 450)
      ..cubicTo(540, 420, 572, 392, 605, 377);
    canvas.drawPath(veins, _line(AppColors.teal, 19));
    canvas.drawPath(body, _line(AppColors.ink, 20));
  }

  void _face(Canvas canvas) {
    final cheek = Paint()..color = AppColors.cheek;
    for (final x in const [345.0, 623.0]) {
      final centre = Offset(x, 617);
      canvas.drawOval(
        Rect.fromCenter(center: centre, width: 60, height: 44),
        cheek,
      );
    }

    for (final x in const [380.0, 588.0]) {
      if (pose.happy) {
        final arc = Path()
          ..moveTo(x - 24, 568)
          ..quadraticBezierTo(x, 528, x + 24, 568);
        canvas.drawPath(arc, _line(AppColors.ink, 18));
      } else {
        canvas.drawOval(
          Rect.fromCenter(
            center: Offset(x, 561),
            width: 44,
            height: math.max(8, 56 * pose.eyeOpen),
          ),
          Paint()..color = AppColors.ink,
        );
      }
    }

    final mouth = Path()
      ..moveTo(443, 603)
      ..cubicTo(
        455,
        pose.happy ? 652 : 631,
        506,
        pose.happy ? 652 : 631,
        518,
        603,
      );
    canvas.drawPath(mouth, _line(AppColors.ink, 19));
  }

  Paint _line(Color color, double width) => Paint()
    ..color = color
    ..style = PaintingStyle.stroke
    ..strokeWidth = width
    ..strokeCap = StrokeCap.round
    ..strokeJoin = StrokeJoin.round;

  @override
  bool shouldRepaint(MascotPainter oldDelegate) => oldDelegate.pose != pose;
}
