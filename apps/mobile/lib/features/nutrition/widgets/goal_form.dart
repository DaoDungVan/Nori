import 'package:flutter/material.dart';

import '../../../l10n/app_localizations.dart';
import '../../../widgets/form_sheet.dart';
import '../../../widgets/number_field.dart';
import '../../home/day_controller.dart';
import '../models/nutrition_goal.dart';

/// Sets the daily target. Saving needs the confirmation of docs/PRODUCT.md.
class GoalForm extends StatefulWidget {
  const GoalForm({required this.day, super.key});

  final DayController day;

  @override
  State<GoalForm> createState() => _GoalFormState();
}

class _GoalFormState extends State<GoalForm> {
  late final _target = TextEditingController(
    text: widget.day.goal?.dailyCalorieTargetKcal.toString(),
  );
  bool _confirmed = false;

  @override
  void dispose() {
    _target.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);

    return FormSheet(
      title: l10n.goalTitle,
      onSubmit: () => widget.day.setGoal(
        NutritionGoal(dailyCalorieTargetKcal: int.parse(_target.text)),
      ),
      secondary: widget.day.goal == null ? null : l10n.goalRemove,
      onSecondary: widget.day.deleteGoal,
      children: [
        // The limits mirror packages/shared/src/nutrition.ts.
        NumberField(
          controller: _target,
          label: l10n.goalFieldLabel,
          min: 1200,
          max: 6000,
        ),
        FormField<bool>(
          validator: (_) => _confirmed ? null : l10n.goalConfirmRequired,
          builder: (field) => Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CheckboxListTile(
                value: _confirmed,
                onChanged: (value) {
                  setState(() => _confirmed = value ?? false);
                  field.didChange(value);
                },
                title: Text(l10n.goalConfirm),
                controlAffinity: ListTileControlAffinity.leading,
                contentPadding: EdgeInsets.zero,
              ),
              if (field.errorText case final error?)
                Text(error, style: TextStyle(color: theme.colorScheme.error)),
            ],
          ),
        ),
        Text(l10n.goalAdvice, style: theme.textTheme.bodySmall),
      ],
    );
  }
}
