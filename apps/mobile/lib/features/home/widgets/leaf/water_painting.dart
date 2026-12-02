import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';

import '../../../../theme/leaf_colors.dart';
import 'leaf_scene.dart';
import 'leaf_shape.dart';

/// The water inside a leaf: two flat waves.
class WaterPainting {
  WaterPainting(this.scene, this.tone);

  static const _left = 246.0;
  static const _right = 802.0;
  static const _floor = 830.0;

  final LeafScene scene;
  final LeafTone tone;

  double get _restingY {
    const area = LeafShape.bounds;
    return area.bottom - scene.level.clamp(0.0, 1.02) * area.height;
  }

  /// Height of the surface at `x`. The far wave runs out of step. The waves are
  /// tall in path units because the leaf is drawn small.
  double _surfaceY(double x, {bool far = false}) {
    final t = scene.time;
    final swell = far
        ? 28 * math.sin(x * 0.014 - t * 1.7) +
              10 * math.sin(x * 0.027 + t * 2.3)
        : 20 * math.sin(x * 0.016 + t * 2.1) +
              8 * math.sin(x * 0.031 - t * 3.1);
    final columns = scene.surface.columns;
    final at = (x - _left) / (_right - _left) * (columns - 1);
    final i = at.floor().clamp(0, columns - 2);
    final heights = scene.surface.heights;
    final push = ui.lerpDouble(heights[i], heights[i + 1], at - i)! * 2;
    // The water is calm when the leaf is empty or full.
    final calm = (math.min(scene.level, 1 - scene.level) * 8).clamp(0.15, 1.0);
    return _restingY + (swell + (far ? -push : push)) * calm;
  }

  Path _below({bool far = false}) {
    final path = Path()..moveTo(_left, _surfaceY(_left, far: far));
    for (var x = _left + 8; x <= _right; x += 8) {
      path.lineTo(x, _surfaceY(x, far: far));
    }
    return path
      ..lineTo(_right, _floor)
      ..lineTo(_left, _floor)
      ..close();
  }

  void paint(Canvas canvas) {
    canvas
      ..drawPath(_below(far: true), Paint()..color = tone.wave)
      ..drawPath(_below(), Paint()..color = tone.fill);
  }
}
