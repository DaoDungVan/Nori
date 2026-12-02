import 'package:flutter/material.dart';

import '../../../l10n/app_localizations.dart';
import '../../../widgets/form_sheet.dart';
import '../../../widgets/number_field.dart';
import '../../home/day_controller.dart';
import '../models/exercise.dart';
import '../muscle_labels.dart';

class ExerciseForm extends StatefulWidget {
  const ExerciseForm({required this.day, this.workout, super.key});

  final DayController day;

  /// The workout being changed. Null adds a new one.
  final Exercise? workout;

  @override
  State<ExerciseForm> createState() => _ExerciseFormState();
}

class _ExerciseFormState extends State<ExerciseForm> {
  late final _activity = TextEditingController(text: widget.workout?.activity);
  late final _duration = TextEditingController(
    text: widget.workout?.durationMinutes.toString(),
  );
  late final _burned = TextEditingController(
    text: widget.workout?.caloriesBurnedKcal?.toString(),
  );
  late final _groups = <MuscleGroup>{...?widget.workout?.muscleGroups};

  @override
  void dispose() {
    _activity.dispose();
    _duration.dispose();
    _burned.dispose();
    super.dispose();
  }

  Future<void> _save() {
    final old = widget.workout;
    final workout = Exercise(
      id: old?.id ?? '',
      activity: _activity.text.trim(),
      durationMinutes: int.parse(_duration.text),
      caloriesBurnedKcal: int.tryParse(_burned.text),
      performedAt: old?.performedAt ?? widget.day.timeForNewRecord(),
      muscleGroups: _groups.toList(),
      note: old?.note,
    );
    return old == null
        ? widget.day.addWorkout(workout)
        : widget.day.updateWorkout(workout);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return FormSheet(
      title: widget.workout == null
          ? l10n.newWorkoutTitle
          : l10n.editWorkoutTitle,
      onSubmit: _save,
      children: [
        TextFormField(
          controller: _activity,
          decoration: InputDecoration(
            labelText: l10n.activityLabel,
            counterText: '',
          ),
          maxLength: 120,
          textCapitalization: TextCapitalization.sentences,
          textInputAction: TextInputAction.next,
          validator: (value) =>
              (value ?? '').trim().isEmpty ? l10n.fieldRequired : null,
        ),
        NumberField(
          controller: _duration,
          label: l10n.durationLabel,
          min: 1,
          max: 1440,
        ),
        NumberField(
          controller: _burned,
          label: l10n.burnedLabel,
          min: 0,
          max: 10000,
          optional: true,
        ),
        Text(l10n.muscleGroupsLabel),
        Wrap(
          spacing: 8,
          children: [
            for (final group in MuscleGroup.values)
              FilterChip(
                label: Text(muscleLabel(l10n, group)),
                selected: _groups.contains(group),
                onSelected: (selected) => setState(
                  () => selected ? _groups.add(group) : _groups.remove(group),
                ),
              ),
          ],
        ),
      ],
    );
  }
}
