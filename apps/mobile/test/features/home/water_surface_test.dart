import 'package:flutter_test/flutter_test.dart';
import 'package:nori/features/home/widgets/leaf/water_surface.dart';

void main() {
  test('a push travels across the water and dies down', () {
    final water = WaterSurface()..push(0, 20);
    final farWall = water.columns - 1;
    var reached = 0.0;
    for (var frame = 0; frame < 180; frame++) {
      water.tick();
      final height = water.heights[farWall].abs();
      if (height > reached) reached = height;
    }
    expect(reached, greaterThan(0.5));

    for (var frame = 0; frame < 900; frame++) {
      water.tick();
    }
    expect(water.motion, lessThan(0.05));
  });
}
