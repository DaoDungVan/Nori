import 'package:flutter/material.dart';

import '../../../l10n/app_localizations.dart';
import '../../../widgets/display_text.dart';
import '../../home/widgets/today/section_card.dart';
import '../wellbeing_controller.dart';
import 'advice_notes.dart';
import 'mood_row.dart';
import 'sleep_row.dart';
import 'week_checks.dart';

/// Today's check-in: mood and last night's sleep.
class WellbeingCard extends StatelessWidget {
  const WellbeingCard({required this.wellbeing, super.key});

  final WellbeingController wellbeing;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return ListenableBuilder(
      listenable: wellbeing,
      builder: (context, _) {
        final error = wellbeing.error;
        return SectionCard(
          title: l10n.wellbeingTitle,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: 12,
                children: [
                  if (error != null) ...[
                    Text(apiErrorText(l10n, error)),
                    TextButton(
                      onPressed: wellbeing.load,
                      child: Text(l10n.retry),
                    ),
                  ] else if (!wellbeing.loaded)
                    const Center(child: CircularProgressIndicator())
                  else ...[
                    MoodRow(wellbeing: wellbeing),
                    const Divider(height: 1),
                    SleepRow(wellbeing: wellbeing),
                    AdviceNotes(
                      sleep: wellbeing.sleep,
                      week: wellbeing.week,
                      today: wellbeing.day.isToday,
                    ),
                    // One day alone is not a week to look at.
                    if (wellbeing.week.where((day) => !day.isEmpty).length >
                        1) ...[
                      const Divider(height: 1),
                      WeekChecks(week: wellbeing.week),
                    ],
                  ],
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}
