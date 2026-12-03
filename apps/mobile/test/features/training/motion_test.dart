import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nori/features/training/catalog/exercise_catalog.dart';
import 'package:nori/features/training/motion/exercise_motions.dart';
import 'package:nori/features/training/motion/motion_figure.dart';
import 'package:nori/theme/app_theme.dart';

Future<void> _show(WidgetTester tester, {required bool still}) async {
  tester.platformDispatcher.accessibilityFeaturesTestValue =
      FakeAccessibilityFeatures(disableAnimations: still);
  addTearDown(tester.platformDispatcher.clearAllTestValues);
  await tester.pumpWidget(
    MaterialApp(
      theme: AppTheme.light(),
      home: Scaffold(
        body: MotionFigure(motion: exerciseMotions[12]!, label: 'Squat'),
      ),
    ),
  );
}

void main() {
  test('draws every exercise of the catalogue, and nothing else', () {
    final ids = {for (final exercise in exerciseCatalog) exercise.id};
    expect(ids.containsAll(exerciseMotions.keys), true);
    expect(exerciseMotions.keys.toSet().containsAll(ids), true);
  });

  testWidgets('paints every movement from start to end', (tester) async {
    for (final motion in exerciseMotions.values) {
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light(),
          home: Scaffold(
            body: MotionFigure(motion: motion, label: 'x'),
          ),
        ),
      );
      for (var step = 0; step < 4; step++) {
        await tester.pump(const Duration(milliseconds: 500));
      }
      expect(tester.takeException(), isNull);
    }
  });

  testWidgets('keeps moving, and stands still with reduced motion', (
    tester,
  ) async {
    await _show(tester, still: false);
    await tester.pump(const Duration(seconds: 5));
    expect(tester.hasRunningAnimations, true);

    await _show(tester, still: true);
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  });
}
