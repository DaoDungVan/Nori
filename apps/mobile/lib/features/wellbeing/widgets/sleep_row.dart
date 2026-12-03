import 'package:flutter/material.dart';

import '../../../l10n/app_localizations.dart';
import '../../../widgets/form_sheet.dart';
import '../models/sleep.dart';
import '../wellbeing_controller.dart';
import 'repeat_night.dart';
import 'run_change.dart';
import 'sleep_form.dart';

String sleepLength(AppLocalizations l10n, Duration length) {
  final hours = '${length.inHours}';
  final minutes = length.inMinutes % 60;
  return minutes == 0
      ? l10n.sleepHours(hours)
      : l10n.sleepHoursMinutes(hours, '$minutes');
}

/// The night that ended on the shown day.
class SleepRow extends StatelessWidget {
  const SleepRow({required this.wellbeing, super.key});

  final WellbeingController wellbeing;

  Future<void> _open(BuildContext context, Sleep? sleep) =>
      showFormSheet(context, SleepForm(wellbeing: wellbeing, sleep: sleep));

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final sleep = wellbeing.sleep;

    if (sleep == null) {
      // The button takes the whole width, so it sits under the line.
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 10,
        children: [
          Text(l10n.sleepEmpty, style: theme.textTheme.bodyLarge),
          if (wellbeing.lastSleep case final last?)
            RepeatNight(wellbeing: wellbeing, last: last),
          FilledButton.tonal(
            onPressed: () => _open(context, null),
            child: Text(l10n.sleepAdd),
          ),
        ],
      );
    }

    final times =
        '${clockText(TimeOfDay.fromDateTime(sleep.bedAt))} – '
        '${clockText(TimeOfDay.fromDateTime(sleep.wokeAt))}';
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 6,
      children: [
        Text(
          '${sleepLength(l10n, sleep.length)} · '
          '${qualityLabel(l10n, sleep.quality)}',
          style: theme.textTheme.titleSmall,
        ),
        Text('${l10n.sleepTitle}: $times', style: theme.textTheme.bodyMedium),
        Wrap(
          spacing: 8,
          children: [
            TextButton(
              onPressed: () => _open(context, sleep),
              child: Text(l10n.sleepEdit),
            ),
            TextButton(
              onPressed: () => confirmAndRun(
                context,
                name: l10n.sleepTitle,
                change: () => wellbeing.deleteSleep(sleep.id),
              ),
              child: Text(l10n.delete),
            ),
          ],
        ),
      ],
    );
  }
}
