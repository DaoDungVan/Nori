import 'package:flutter/material.dart';

import '../../../l10n/app_localizations.dart';
import '../../../widgets/form_sheet.dart';
import '../../exercise/widgets/exercise_form.dart';
import '../../nutrition/widgets/meal_form.dart';
import '../day_controller.dart';

/// Asks what to add to the shown day, then opens that form.
Future<void> showAddMenu(BuildContext context, DayController day) async {
  final l10n = AppLocalizations.of(context);
  final form = await showModalBottomSheet<Widget>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (context) => SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 12,
        children: [
          FilledButton.icon(
            onPressed: () => Navigator.pop(context, MealForm(day: day)),
            icon: const Icon(Icons.restaurant),
            label: Text(l10n.addMeal),
          ),
          OutlinedButton.icon(
            onPressed: () => Navigator.pop(context, ExerciseForm(day: day)),
            icon: const Icon(Icons.fitness_center),
            label: Text(l10n.addWorkout),
          ),
        ],
      ),
    ),
  );
  if (form != null && context.mounted) await showFormSheet(context, form);
}
