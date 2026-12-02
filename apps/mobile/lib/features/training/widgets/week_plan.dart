import 'package:flutter/material.dart';

import '../../../l10n/app_localizations.dart';
import '../models/training_prefs.dart';
import '../plan_builder.dart';
import 'training_labels.dart';

/// The seven days with the training ones marked, and what each is for.
class WeekPlan extends StatelessWidget {
  const WeekPlan({required this.prefs, super.key});

  final TrainingPrefs prefs;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    // narrowWeekdays starts on Sunday.
    final names = MaterialLocalizations.of(context).narrowWeekdays;
    final training = trainingWeekdays(prefs.days);
    final today = DateTime.now().weekday;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 6,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            for (var day = 1; day <= 7; day++)
              Flexible(
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 2),
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: training.contains(day)
                        ? theme.colorScheme.primaryContainer
                        : null,
                    border: day == today
                        ? Border.all(color: theme.colorScheme.primary, width: 2)
                        : null,
                  ),
                  child: FittedBox(
                    child: Text(
                      names[day % 7],
                      style: TextStyle(
                        color: training.contains(day)
                            ? theme.colorScheme.onPrimaryContainer
                            : null,
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
        for (final day in training)
          if (sessionFor(prefs, day) case final session?)
            Text(
              '${names[day % 7]}: ${dayLabel(l10n, session)}',
              style: theme.textTheme.bodySmall,
            ),
      ],
    );
  }
}
