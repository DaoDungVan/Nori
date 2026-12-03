import '../../catalog/exercise_catalog.dart';
import '../../models/catalog_exercise.dart';
import '../../models/training_prefs.dart';
import '../../session_math.dart';

/// "05:09": minutes and seconds on the session's clock.
String clockLabel(Duration elapsed) =>
    '${'${elapsed.inMinutes}'.padLeft(2, '0')}:'
    '${'${elapsed.inSeconds % 60}'.padLeft(2, '0')}';

/// What a session was started with.
class SessionPlan {
  SessionPlan(Map<int, int> plan, this.prefs)
    : items = [
        for (final MapEntry(:key, :value) in plan.entries)
          if (exerciseById(key) case final exercise?) (exercise, value),
      ];

  /// Each exercise with how many times it was added.
  final List<(CatalogExercise, int)> items;

  /// As they were when the session began.
  final TrainingPrefs? prefs;

  /// Ticks an exercise asks for: its sets, or one for a timed one.
  int parts(CatalogExercise exercise, int times) =>
      exercise.inSets ? plannedSets(prefs, times) : 1;

  /// Whether every tick of every exercise is there.
  bool allDone(Map<int, Set<int>> done) => items.every(
    (one) => (done[one.$1.id]?.length ?? 0) == parts(one.$1, one.$2),
  );

  /// The planned minutes of a timed exercise, or its sets with their rest.
  int? kcal(CatalogExercise exercise, int times, double? weightKg) {
    if (weightKg == null) return null;
    final minutes = exercise.inSets
        ? plannedSets(prefs, times) * minutesPerSet
        : plannedMinutes(exercise, prefs, times);
    return estimateKcal([(exercise, 1)], weightKg: weightKg, minutes: minutes);
  }
}
