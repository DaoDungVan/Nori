import 'dart:math' as math;

import 'package:flutter/foundation.dart';

import 'water_surface.dart';

/// Everything about a leaf that changes from frame to frame.
class LeafScene extends ChangeNotifier {
  LeafScene({required this.targetLevel});

  final surface = WaterSurface();
  final _random = math.Random(7);

  /// 0 is empty, 1 is full.
  double targetLevel;

  double level = 0;
  double _levelSpeed = 0;

  /// Seconds since the leaf appeared.
  double time = 0;

  double _pending = 0;
  double _nextDrop = 0.4;

  /// A new amount makes the water slosh towards it.
  void retarget(double level) {
    if (level != targetLevel) {
      surface
        ..push(0.2, 9)
        ..push(0.75, -7);
    }
    targetLevel = level;
  }

  /// The still picture, used when motion is reduced.
  void settle() {
    level = targetLevel;
    notifyListeners();
  }

  void advance(double seconds) {
    // A fixed step keeps the water the same at any frame rate.
    _pending = math.min(_pending + seconds, 0.1);
    while (_pending >= 1 / 60) {
      _pending -= 1 / 60;
      _step(1 / 60);
    }
    notifyListeners();
  }

  void _step(double dt) {
    time += dt;
    _levelSpeed = (_levelSpeed + (targetLevel - level) * 0.012) * 0.9;
    level += _levelSpeed;

    // Small drops keep the surface alive.
    if (time >= _nextDrop) {
      surface.push(_random.nextDouble(), _random.nextDouble() * 5 - 2.5);
      _nextDrop = time + 0.5 + _random.nextDouble() * 0.8;
    }
    surface.tick();
  }
}
