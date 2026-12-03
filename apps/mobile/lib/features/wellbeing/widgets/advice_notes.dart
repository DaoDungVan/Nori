import 'package:flutter/material.dart';

import '../../../l10n/app_localizations.dart';
import '../advice.dart';
import '../models/sleep.dart';
import 'sleep_form.dart';

/// What Nori has to say about the night and the past days.
class AdviceNotes extends StatelessWidget {
  const AdviceNotes({
    required this.sleep,
    required this.week,
    required this.today,
    super.key,
  });

  final Sleep? sleep;
  final List<DayCheck> week;

  /// Whether the shown day is today; there is no "tonight" for a past one.
  final bool today;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final sleep = this.sleep;
    final notes = [
      if (sleep != null) ...[
        if (sleep.length >= advisedSleep)
          l10n.adviceEnough
        else
          // Counted back from when they got up, not from last night.
          today
              ? l10n.adviceShortTonight(
                  clockText(TimeOfDay.fromDateTime(sleep.wokeAt)),
                  clockText(
                    TimeOfDay.fromDateTime(sleep.wokeAt.subtract(advisedSleep)),
                  ),
                )
              : l10n.adviceShort,
        if (today && isTired(sleep)) l10n.adviceLighter,
      ],
      if (lowDays(week) >= lowDaysToMention) l10n.adviceTalk,
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 6,
      children: [
        for (final note in notes)
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 8,
            children: [
              Icon(
                Icons.lightbulb_outline,
                size: 18,
                color: theme.colorScheme.primary,
              ),
              Expanded(child: Text(note, style: theme.textTheme.bodySmall)),
            ],
          ),
      ],
    );
  }
}
