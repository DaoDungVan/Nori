import 'package:flutter/material.dart';

import '../models/exercise.dart';
import 'body_shapes.dart';

/// A schematic body, front or back, with the trained muscle groups lit.
class BodyPainter extends CustomPainter {
  BodyPainter({
    required this.front,
    required this.trained,
    required this.glow,
    required this.colors,
  });

  final bool front;
  final Set<MuscleGroup> trained;

  /// Strength of the lit muscles, 0 to 1.
  final double glow;
  final ColorScheme colors;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.scale(
      size.width / BodyShapes.size.width,
      size.height / BodyShapes.size.height,
    );
    final skin = Paint()..color = colors.surfaceContainerHighest;
    canvas
      ..drawPath(BodyShapes.silhouette, skin)
      ..drawOval(BodyShapes.head, skin);

    final resting = Paint()
      ..color = colors.onSurfaceVariant.withValues(alpha: 0.14);
    final lit = Paint()..color = colors.primary.withValues(alpha: glow);
    final halo = Paint()
      ..color = colors.primary.withValues(alpha: glow * 0.6)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 4);
    final muscles = front ? BodyShapes.front : BodyShapes.back;
    for (final MapEntry(key: group, value: path) in muscles.entries) {
      final worked = trained.contains(group);
      if (worked) canvas.drawPath(path, halo);
      canvas.drawPath(path, worked ? lit : resting);
    }
  }

  @override
  bool shouldRepaint(BodyPainter old) =>
      old.glow != glow ||
      old.front != front ||
      old.colors != colors ||
      old.trained.length != trained.length ||
      !old.trained.containsAll(trained);
}
