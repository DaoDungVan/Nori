import '../../../l10n/app_localizations.dart';
import '../catalog/exercise_text.dart';
import '../models/catalog_exercise.dart';
import '../models/training_prefs.dart';
import '../plan_builder.dart';
import '../session_math.dart';

String focusLabel(AppLocalizations l10n, Focus focus) => switch (focus) {
  Focus.lower => l10n.focusLower,
  Focus.upper => l10n.focusUpper,
  Focus.core => l10n.focusCore,
  Focus.full => l10n.focusFull,
  Focus.cardio => l10n.focusCardio,
};

/// What a day is called: a cardio day goes by its main exercise.
String dayLabel(AppLocalizations l10n, Session session) =>
    session.focus == Focus.cardio && session.exercises.isNotEmpty
    ? exerciseText(l10n, session.exercises.first.id).$1
    : focusLabel(l10n, session.focus);

String kindLabel(AppLocalizations l10n, ExerciseKind kind) => switch (kind) {
  ExerciseKind.cardio => l10n.kindCardio,
  ExerciseKind.bodyweight => l10n.kindBodyweight,
  ExerciseKind.gym => l10n.kindGym,
  ExerciseKind.sport => l10n.kindSport,
};

String activityLabel(AppLocalizations l10n, Activity activity) =>
    switch (activity) {
      Activity.walk => l10n.likeWalk,
      Activity.run => l10n.likeRun,
      Activity.cycle => l10n.likeCycle,
      Activity.swim => l10n.likeSwim,
      Activity.cardio => l10n.likeCardio,
      Activity.bodyweight => l10n.likeBodyweight,
      Activity.weights => l10n.likeWeights,
      Activity.sport => l10n.likeSport,
    };

String soreLabel(AppLocalizations l10n, SoreArea area) => switch (area) {
  SoreArea.knee => l10n.soreKnee,
  SoreArea.back => l10n.soreBack,
  SoreArea.shoulder => l10n.soreShoulder,
  SoreArea.wrist => l10n.soreWrist,
};

/// "3 hiệp × 12 lần" or "20 phút".
String plannedText(
  AppLocalizations l10n,
  CatalogExercise exercise,
  TrainingPrefs? prefs,
  int times,
) {
  if (!exercise.inSets) {
    return l10n.minutesPlanned('${plannedMinutes(exercise, prefs, times)}');
  }
  final sets = '${plannedSets(prefs, times)}';
  return exercise.seconds
      ? l10n.setsSeconds(sets, '${exercise.reps}')
      : l10n.setsReps(sets, '${exercise.reps}');
}
