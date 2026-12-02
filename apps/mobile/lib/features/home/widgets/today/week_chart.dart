import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../../l10n/app_localizations.dart';
import '../../../../theme/leaf_colors.dart';
import '../../../../widgets/display_text.dart';
import '../../../nutrition/meal_history.dart';
import 'section_card.dart';
import 'week_bar.dart';

/// Energy eaten over the seven days that end with the shown one.
class WeekChart extends StatelessWidget {
  const WeekChart({required this.days, required this.target, super.key});

  /// Oldest first; the last one is the shown day.
  final List<DayEnergy> days;

  /// Null when the user has not set one.
  final int? target;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final target = this.target;
    final muted = theme.textTheme.bodySmall?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );
    final before = [for (final day in days.take(days.length - 1)) ?day.kcal];
    final highest = days.fold<int>(
      target ?? 0,
      (highest, day) => math.max(highest, day.kcal ?? 0),
    );
    final top = math.max(highest * 1.2, 1).toDouble();

    return SectionCard(
      title: l10n.weekTitle,
      trailing: Text(l10n.weekUnit, style: muted),
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Days without a record are left out, not counted as zero.
              Text(
                before.isEmpty
                    ? l10n.weekEmpty
                    : l10n.weekAverage(
                        before.length,
                        formatNumber(
                          (before.reduce((a, b) => a + b) / before.length)
                              .round(),
                        ),
                      ),
                style: muted,
              ),
              if (target != null)
                Text(l10n.weekTarget(formatNumber(target)), style: muted),
              const SizedBox(height: 12),
              // The bars keep their room; each one is also read out in full.
              MediaQuery.withClampedTextScaling(
                maxScaleFactor: 1.2,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    for (final (index, day) in days.indexed)
                      Expanded(
                        child: WeekBar(
                          day: day,
                          top: top,
                          target: target,
                          shown: index == days.length - 1,
                          tone: LeafColors.of(context).eating,
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
