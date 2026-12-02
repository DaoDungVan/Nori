import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../l10n/app_localizations.dart';
import '../advice.dart';
import 'mood_face.dart';
import 'mood_row.dart';
import 'sleep_row.dart';

/// Seven days of sleep as bars against the advised length, with the mood of
/// each day under it. Two measures, so two rows and no shared scale.
class WeekChecks extends StatelessWidget {
  const WeekChecks({required this.week, super.key});

  static const _plot = 72.0;

  /// A taller night raises the top of the plot.
  static const _topHours = 10.0;

  /// Oldest first.
  final List<DayCheck> week;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final muted = theme.textTheme.bodySmall?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );
    final top = week.fold(
      _topHours,
      (top, day) => math.max(top, (day.slept?.inMinutes ?? 0) / 60),
    );
    final compared = moodBySleep(week);
    String score(double value) => value.toStringAsFixed(1).replaceAll('.', ',');

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 6,
      children: [
        Text(l10n.checksTitle, style: theme.textTheme.titleSmall),
        Text(l10n.checksLegend, style: muted),
        // The columns keep their room; each one is also read out in full.
        MediaQuery.withClampedTextScaling(
          maxScaleFactor: 1.2,
          child: Row(
            children: [
              for (final day in week)
                Expanded(child: _column(context, day, top)),
            ],
          ),
        ),
        if (compared != null)
          Text(
            l10n.checksCompare(score(compared.enough), score(compared.short)),
            style: theme.textTheme.bodySmall,
          ),
      ],
    );
  }

  Widget _column(BuildContext context, DayCheck day, double top) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final slept = day.slept;
    final mood = day.mood;
    // Sunday is 7; the Vietnamese week names Monday "T2".
    final weekday = day.date.weekday == DateTime.sunday
        ? 'CN'
        : 'T${day.date.weekday + 1}';
    final label = [
      '$weekday ${day.date.day}/${day.date.month}',
      if (slept != null) sleepLength(l10n, slept),
      if (mood != null) moodLabel(l10n, mood),
      if (day.isEmpty) l10n.weekNoData,
    ].join(', ');
    final line = advisedSleep.inHours / top * _plot;

    return Tooltip(
      message: label,
      excludeFromSemantics: true,
      child: Semantics(
        container: true,
        excludeSemantics: true,
        label: label,
        child: Column(
          spacing: 4,
          children: [
            SizedBox(
              height: _plot,
              child: Stack(
                alignment: Alignment.bottomCenter,
                children: [
                  if (slept != null)
                    Container(
                      width: 14,
                      height: slept.inMinutes / 60 / top * _plot,
                      decoration: BoxDecoration(
                        color: theme.colorScheme.primary,
                        borderRadius: const BorderRadius.vertical(
                          top: Radius.circular(4),
                        ),
                      ),
                    ),
                  Positioned(
                    left: 0,
                    right: 0,
                    bottom: line,
                    child: Container(
                      height: 1,
                      color: theme.colorScheme.outline,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox.square(
              dimension: 24,
              child: mood == null
                  ? null
                  : FittedBox(child: MoodFace(level: mood, selected: true)),
            ),
            Text(weekday, style: theme.textTheme.labelSmall),
          ],
        ),
      ),
    );
  }
}
