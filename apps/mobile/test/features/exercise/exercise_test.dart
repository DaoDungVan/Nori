import 'package:flutter_test/flutter_test.dart';
import 'package:nori/features/exercise/models/exercise.dart';

void main() {
  test('reads an exercise without a calorie estimate', () {
    final exercise = Exercise.fromJson({
      'id': 'a',
      'activity': 'Đi bộ',
      'durationMinutes': 30,
      'caloriesBurnedKcal': null,
      'performedAt': '2026-11-30T23:00:00.000Z',
      'muscleGroups': ['legs', 'glutes'],
      'note': null,
    });

    expect(exercise.caloriesBurnedKcal, isNull);
    expect(exercise.muscleGroups, [MuscleGroup.legs, MuscleGroup.glutes]);
    expect(exercise.toInput()['muscleGroups'], ['legs', 'glutes']);
    expect(exercise.toInput()['performedAt'], '2026-11-30T23:00:00.000Z');
    expect(exercise.toInput().containsKey('id'), isFalse);
  });
}
