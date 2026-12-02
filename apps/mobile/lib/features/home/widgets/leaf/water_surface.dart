import 'dart:math' as math;
import 'dart:typed_data';

/// The water surface as a row of columns. Each one pulls its neighbours, so a
/// push travels outwards, bounces off the walls and dies down like water does.
class WaterSurface {
  WaterSurface([this.columns = 56])
    : heights = Float64List(columns),
      _velocity = Float64List(columns);

  static const _spread = 0.22;
  static const _stiffness = 0.006;
  static const _damping = 0.978;

  final int columns;

  /// Offset of each column from the resting level; positive is lower.
  final Float64List heights;
  final Float64List _velocity;

  /// Pushes the water at `position`, from 0 (left) to 1 (right).
  void push(double position, double force) {
    final centre = (position.clamp(0, 1) * (columns - 1)).round();
    for (var offset = -3; offset <= 3; offset++) {
      final i = centre + offset;
      if (i < 0 || i >= columns) continue;
      _velocity[i] += force * (1 - offset.abs() / 4);
    }
  }

  /// Advances by one frame of 1/60 s.
  void tick() {
    for (var i = 0; i < columns; i++) {
      final left = heights[math.max(i - 1, 0)];
      final right = heights[math.min(i + 1, columns - 1)];
      final pull = _spread * (left + right - 2 * heights[i]);
      _velocity[i] = (_velocity[i] + pull - _stiffness * heights[i]) * _damping;
    }
    for (var i = 0; i < columns; i++) {
      heights[i] += _velocity[i];
    }
  }

  /// How far from rest the water is.
  double get motion {
    var total = 0.0;
    for (var i = 0; i < columns; i++) {
      total += heights[i].abs() + _velocity[i].abs();
    }
    return total / columns;
  }
}
