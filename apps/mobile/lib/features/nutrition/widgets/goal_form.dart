import 'dart:async';

import 'package:flutter/material.dart';

import '../../../api/api_client.dart';
import '../../../l10n/app_localizations.dart';
import '../../../widgets/form_sheet.dart';
import '../../../widgets/number_field.dart';
import '../../body/body_api.dart';
import '../../body/models/body_profile.dart';
import '../../body/models/confirm_text.dart';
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
  BodyProfile? _body;

  @override
  void initState() {
    super.initState();
    unawaited(_loadBody());
  }

  /// The server applies the same limits, so a failure only loses the wording.
  Future<void> _loadBody() async {
    try {
      final body = await BodyApi(widget.day.client).profile();
      if (mounted) setState(() => _body = body);
    } on ApiException {
      return;
    }
  }

  @override
  void dispose() {
    _target.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final estimate = _body?.estimate;
    final limit = estimate?.limit;
    // A low weight may keep it, but not eat under what is burned.
    final lowest = limit == EnergyLimit.underweight
        ? estimate?.maintainTargetKcal
        : null;

    if (limit == EnergyLimit.underAge) {
      return Padding(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 12,
          children: [
            Text(l10n.goalTitle, style: theme.textTheme.titleLarge),
            Text(l10n.energyUnderAge),
          ],
        ),
      );
    }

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
          min: lowest ?? 1200,
          max: 6000,
        ),
        if (lowest != null) Text(l10n.energyUnderweight),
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
                title: Text(goalConfirmText(l10n, _body?.input)),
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
