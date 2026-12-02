import 'package:flutter/material.dart';

import '../../../l10n/app_localizations.dart';
import '../catalog/exercise_text.dart';
import '../models/training_prefs.dart';
import '../plan_builder.dart';
import '../training_controller.dart';
import 'training_labels.dart';

/// What the schedule suggests for today, made easier after a bad night
/// unless the full one is asked for.
class TodaySuggestion extends StatefulWidget {
  const TodaySuggestion({
    required this.training,
    required this.prefs,
    required this.tired,
    super.key,
  });

  final TrainingController training;
  final TrainingPrefs prefs;
  final bool tired;

  @override
  State<TodaySuggestion> createState() => _TodaySuggestionState();
}

class _TodaySuggestionState extends State<TodaySuggestion> {
  bool _full = false;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final light = widget.tired && !_full;
    final prefs = light ? widget.prefs.eased() : widget.prefs;
    final weekday = DateTime.now().weekday;
    final days = trainingWeekdays(prefs.days);
    final rest = !days.contains(weekday);
    // A rest day still offers the next session, for who wants to train.
    final session = sessionFor(
      prefs,
      rest
          ? days.firstWhere((day) => day > weekday, orElse: () => days.first)
          : weekday,
    );
    if (session == null) return const SizedBox.shrink();
    final name = dayLabel(l10n, session);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 10,
      children: [
        if (rest) Text(l10n.planRest),
        Text(
          rest ? l10n.planNext(name) : l10n.planToday(name),
          style: theme.textTheme.titleSmall,
        ),
        if (light) Text(l10n.planTired),
        Text(
          [for (final one in session.exercises) exerciseText(l10n, one.id).$1]
              .join(' · '),
        ),
        FilledButton.tonal(
          onPressed: () => widget.training.usePlan([
            for (final one in session.exercises) one.id,
          ], light: light),
          child: Text(l10n.planUseToday),
        ),
        if (widget.tired)
          TextButton(
            onPressed: () => setState(() => _full = !_full),
            child: Text(_full ? l10n.planShowLight : l10n.planShowFull),
          ),
      ],
    );
  }
}
