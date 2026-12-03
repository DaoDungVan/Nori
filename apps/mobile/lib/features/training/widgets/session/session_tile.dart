import 'package:flutter/material.dart';

import '../../../../l10n/app_localizations.dart';
import '../../../../widgets/soft_card.dart';
import '../../catalog/exercise_text.dart';
import '../../models/catalog_exercise.dart';
import '../../motion/exercise_motions.dart';
import '../../motion/motion_figure.dart';
import '../warning_text.dart';

/// One exercise of the running session, with a chip for each set.
class SessionTile extends StatelessWidget {
  const SessionTile({
    required this.exercise,
    required this.planned,
    this.kcal,
    required this.parts,
    required this.done,
    required this.onChanged,
    super.key,
  });

  final CatalogExercise exercise;
  final String planned;

  /// Estimated for the planned time, or null without a body weight.
  final int? kcal;

  /// Sets to tick. A timed exercise has one.
  final int parts;
  final Set<int> done;
  final void Function(int part, bool ticked) onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final (name, how) = exerciseText(l10n, exercise.id);

    return SoftCard(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 8,
          children: [
            Text(
              '$name · $planned',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            if (exerciseMotions[exercise.id] case final motion?)
              MotionFigure(
                motion: motion,
                label: l10n.motionLabel(name),
                height: 120,
              ),
            if (kcal case final value?) Text(l10n.exercisePlannedKcal(value)),
            Text(how, style: theme.textTheme.bodySmall),
            if (exerciseAvoid(l10n, exercise.id) case final avoid?)
              WarningText(avoid, style: theme.textTheme.bodySmall),
            Wrap(
              spacing: 8,
              runSpacing: 4,
              children: [
                for (var part = 1; part <= parts; part++)
                  FilterChip(
                    key: ValueKey('set-${exercise.id}-$part'),
                    label: Text(
                      exercise.inSets
                          ? l10n.sessionSet('$part')
                          : l10n.sessionDone,
                    ),
                    selected: done.contains(part),
                    onSelected: (ticked) => onChanged(part, ticked),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
