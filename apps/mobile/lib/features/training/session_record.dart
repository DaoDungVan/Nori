import '../../l10n/app_localizations.dart';
import '../exercise/models/exercise.dart';
import 'catalog/exercise_text.dart';
import 'models/catalog_exercise.dart';
import 'models/training_prefs.dart';
import 'session_math.dart';

String _cut(String text, int length) =>
    text.length <= length ? text : '${text.substring(0, length - 1)}…';

/// The workout saved for what was ticked in a session.
Exercise sessionRecord(
  AppLocalizations l10n, {
  required List<(CatalogExercise, int)> plan,
  required Map<int, Set<int>> done,
  required TrainingPrefs? prefs,
  required int minutes,
  required double? weightKg,
}) {
  final names = <String>[];
  final details = <String>[];
  final weighed = <(CatalogExercise, int)>[];
  final groups = <MuscleGroup>{};

  for (final (exercise, times) in plan) {
    final ticked = done[exercise.id]?.length ?? 0;
    if (ticked == 0) continue;
    final name = exerciseText(l10n, exercise.id).$1;
    names.add(name);
    groups.addAll(exercise.groups);
    if (exercise.inSets) {
      details.add('$name $ticked/${plannedSets(prefs, times)}');
      weighed.add((exercise, ticked * minutesPerSet));
    } else {
      details.add(name);
      weighed.add((exercise, plannedMinutes(exercise, prefs, times)));
    }
  }

  return Exercise(
    id: '',
    // The limits mirror packages/shared/src/exercise.ts.
    activity: _cut(names.join(', '), 120),
    durationMinutes: minutes,
    caloriesBurnedKcal: weightKg == null
        ? null
        : estimateKcal(weighed, weightKg: weightKg, minutes: minutes),
    performedAt: DateTime.now(),
    muscleGroups: groups.toList(),
    note: _cut(details.join(', '), 500),
  );
}
