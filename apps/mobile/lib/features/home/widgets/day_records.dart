import 'package:flutter/material.dart';

import '../../../l10n/app_localizations.dart';
import '../../../theme/leaf_colors.dart';
import '../../../widgets/display_text.dart';
import '../../../widgets/record_sheet.dart';
import '../../exercise/models/exercise.dart';
import '../../exercise/muscle_labels.dart';
import '../../exercise/widgets/exercise_form.dart';
import '../../nutrition/meal_labels.dart';
import '../../nutrition/models/meal.dart';
import '../../nutrition/widgets/meal_form.dart';
import '../../nutrition/widgets/meal_thumb.dart';
import '../day_controller.dart';

String _clock(BuildContext context, DateTime time) =>
    TimeOfDay.fromDateTime(time.toLocal()).format(context);

/// A meal as listed and shown in detail.
DayRecord mealRecord(BuildContext context, DayController day, Meal meal) {
  final l10n = AppLocalizations.of(context);
  final energy = l10n.kcalValue(formatNumber(meal.caloriesKcal));

  final DayRecord record = (
    id: meal.id,
    time: meal.eatenAt,
    icon: Icons.restaurant,
    tone: LeafColors.of(context).eating,
    name: meal.name,
    kind: l10n.mealOfType(mealTypeLabel(l10n, meal.mealType).toLowerCase()),
    value: energy,
    details: [
      (l10n.detailCalories, energy),
      (l10n.detailTime, _clock(context, meal.eatenAt)),
    ],
    form: MealForm(day: day, meal: meal),
    delete: () => day.deleteMeal(meal.id),
    picture: null,
  );
  if (!meal.hasPhoto) return record;
  return (
    id: record.id,
    time: record.time,
    icon: record.icon,
    tone: record.tone,
    name: record.name,
    kind: record.kind,
    value: record.value,
    details: record.details,
    form: record.form,
    delete: record.delete,
    picture: MealThumb(
      photos: day.photos,
      mealId: meal.id,
      fallback: RecordIcon(record: record),
    ),
  );
}

/// A workout as listed and shown in detail.
DayRecord workoutRecord(
  BuildContext context,
  DayController day,
  Exercise workout,
) {
  final l10n = AppLocalizations.of(context);
  final duration = l10n.minutesValue(workout.durationMinutes);
  final burned = switch (workout.caloriesBurnedKcal) {
    final kcal? => l10n.kcalValue(formatNumber(kcal)),
    null => null,
  };

  return (
    id: workout.id,
    time: workout.performedAt,
    icon: Icons.fitness_center,
    tone: LeafColors.of(context).training,
    name: workout.activity,
    kind: [l10n.addWorkout, ?burned].join(' · '),
    value: duration,
    details: [
      (l10n.detailDuration, duration),
      if (burned != null) (l10n.detailBurned, burned),
      if (workout.muscleGroups.isNotEmpty)
        (
          l10n.detailMuscles,
          workout.muscleGroups
              .map((group) => muscleLabel(l10n, group))
              .join(', '),
        ),
      (l10n.detailTime, _clock(context, workout.performedAt)),
    ],
    form: ExerciseForm(day: day, workout: workout),
    delete: () => day.deleteWorkout(workout.id),
    picture: null,
  );
}
