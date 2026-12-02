import 'models/catalog_exercise.dart';
import 'models/training_prefs.dart';

/// Rough length of one set with its rest, used to weigh a mixed session.
const minutesPerSet = 2;

/// Sets planned for a strength exercise added [times] times.
int plannedSets(TrainingPrefs? prefs, int times) => (prefs?.sets ?? 2) * times;

/// Minutes planned for a timed exercise added [times] times.
int plannedMinutes(CatalogExercise exercise, TrainingPrefs? prefs, int times) =>
    (exercise.kind == ExerciseKind.sport ? 45 : prefs?.cardioMinutes ?? 15) *
    times;

/// Calories on top of resting, from how hard each part was and how long it
/// weighed. Resting is left out because the daily estimate already has it.
int estimateKcal(
  Iterable<(CatalogExercise, int)> done, {
  required double weightKg,
  required int minutes,
}) {
  var weight = 0;
  var total = 0.0;
  for (final (exercise, part) in done) {
    weight += part;
    total += exercise.met * part;
  }
  if (weight == 0) return 0;
  return ((total / weight - 1) * weightKg * minutes / 60).round();
}
