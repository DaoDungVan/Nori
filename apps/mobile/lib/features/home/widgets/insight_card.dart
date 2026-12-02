import 'package:flutter/material.dart';

import '../../../l10n/app_localizations.dart';
import '../../exercise/models/exercise.dart';
import '../../exercise/muscle_labels.dart';

/// One sentence about the day's training, with a way to see it on the body.
class InsightCard extends StatelessWidget {
  const InsightCard({
    required this.trained,
    required this.today,
    required this.onShowBody,
    super.key,
  });

  final Set<MuscleGroup> trained;
  final bool today;
  final VoidCallback onShowBody;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final names = [
      for (final group in MuscleGroup.values)
        if (trained.contains(group)) muscleLabel(l10n, group).toLowerCase(),
    ];
    final list = names.length < 2
        ? names.join()
        : l10n.listAnd(
            names.sublist(0, names.length - 1).join(', '),
            names.last,
          );

    return Material(
      color: theme.colorScheme.secondaryContainer,
      borderRadius: BorderRadius.circular(24),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onShowBody,
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                today ? l10n.insightToday(list) : l10n.insightPast(list),
                style: theme.textTheme.titleSmall?.copyWith(
                  color: theme.colorScheme.onSecondaryContainer,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                '${l10n.seeBody} →',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.primary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
