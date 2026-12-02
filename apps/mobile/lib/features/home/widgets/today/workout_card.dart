import 'package:flutter/material.dart';

import '../../../../l10n/app_localizations.dart';
import '../../../../widgets/form_sheet.dart';
import '../../../../widgets/record_list.dart';
import '../../../exercise/widgets/exercise_form.dart';
import '../../day_controller.dart';
import '../day_records.dart';
import 'section_card.dart';

/// The workouts of the day, with a way to add one.
class WorkoutCard extends StatelessWidget {
  const WorkoutCard({required this.day, super.key});

  final DayController day;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return SectionCard(
      title: l10n.trainingTitle,
      trailing: TextButton(
        key: const ValueKey('add-workout'),
        onPressed: () => showFormSheet(context, ExerciseForm(day: day)),
        child: Text(l10n.add, semanticsLabel: '${l10n.add} ${l10n.addWorkout}'),
      ),
      children: [
        if (day.workouts.isEmpty)
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 4),
            child: Text(
              l10n.workoutEmpty,
              style: TextStyle(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),
          )
        else
          for (final workout in day.workouts)
            RecordRow(
              key: ValueKey(workout.id),
              record: workoutRecord(context, day, workout),
            ),
      ],
    );
  }
}
