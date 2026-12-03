import 'package:flutter/material.dart';

import '../../../l10n/app_localizations.dart';
import '../models/reminder.dart';
import '../reminder_texts.dart';

/// One kind of reminder: tap for the time, switch to turn it on.
class ReminderTile extends StatelessWidget {
  const ReminderTile({
    required this.kind,
    required this.reminder,
    required this.workoutDays,
    required this.onSwitch,
    required this.onPickTime,
    super.key,
  });

  final ReminderKind kind;
  final Reminder reminder;
  final List<int> workoutDays;
  final ValueChanged<bool>? onSwitch;
  final VoidCallback? onPickTime;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final material = MaterialLocalizations.of(context);
    final time = material.formatTimeOfDay(
      TimeOfDay(hour: reminder.hour, minute: reminder.minute),
      alwaysUse24HourFormat: true,
    );
    // narrowWeekdays starts on Sunday.
    final names = material.narrowWeekdays;
    final when = switch (kind) {
      ReminderKind.workout when workoutDays.isEmpty => l10n.reminderNoWorkout,
      ReminderKind.workout => [
        for (final day in workoutDays) names[day % 7],
      ].join(', '),
      ReminderKind.weigh => l10n.reminderSunday,
      ReminderKind.comeBack => l10n.reminderComeBackWhen,
      _ => l10n.reminderEveryDay,
    };

    return ListTile(
      title: Text(reminderTitle(l10n, kind)),
      subtitle: Text('$time · $when'),
      onTap: onPickTime,
      trailing: Switch(value: reminder.on, onChanged: onSwitch),
    );
  }
}
