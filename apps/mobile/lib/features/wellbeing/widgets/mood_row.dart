import 'package:flutter/material.dart';

import '../../../l10n/app_localizations.dart';
import '../wellbeing_controller.dart';
import 'mood_face.dart';
import 'run_change.dart';

String moodLabel(AppLocalizations l10n, int level) => switch (level) {
  1 => l10n.mood1,
  2 => l10n.mood2,
  3 => l10n.mood3,
  4 => l10n.mood4,
  _ => l10n.mood5,
};

/// Five faces; one tap records how the day feels.
class MoodRow extends StatelessWidget {
  const MoodRow({required this.wellbeing, super.key});

  final WellbeingController wellbeing;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final mood = wellbeing.mood;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 4,
      children: [
        Text(
          wellbeing.day.isToday
              ? l10n.moodQuestionToday
              : l10n.moodQuestionPast,
          style: theme.textTheme.bodyMedium,
        ),
        // Kept close together on a wide screen.
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 320),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              for (var level = 1; level <= 5; level++)
                Flexible(
                  child: Semantics(
                    selected: mood?.level == level,
                    child: IconButton(
                      key: ValueKey('mood-$level'),
                      tooltip: moodLabel(l10n, level),
                      padding: const EdgeInsets.all(4),
                      onPressed: () =>
                          runChange(context, () => wellbeing.setMood(level)),
                      icon: FittedBox(
                        child: MoodFace(
                          level: level,
                          selected: mood?.level == level,
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
        if (mood != null)
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Text(
                moodLabel(l10n, mood.level),
                style: theme.textTheme.titleSmall,
              ),
              TextButton(
                onPressed: () => confirmAndRun(
                  context,
                  name: l10n.moodRecord(moodLabel(l10n, mood.level)),
                  change: () => wellbeing.deleteMood(mood.id),
                ),
                child: Text(l10n.moodRemove),
              ),
            ],
          ),
      ],
    );
  }
}
