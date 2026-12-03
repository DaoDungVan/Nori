import 'models/reminder.dart';

/// One notification: daily, weekly where [weekday] is set, or once where
/// [daysAway] is set.
class PlannedReminder {
  const PlannedReminder(
    this.kind,
    this.hour,
    this.minute, {
    this.weekday,
    this.daysAway,
  });

  final ReminderKind kind;
  final int hour;
  final int minute;

  /// Monday is 1, as in [DateTime.weekday].
  final int? weekday;

  /// Days from the last time the app was opened.
  final int? daysAway;

  /// Stays the same for a kind and day, so a new schedule replaces the old.
  int get id => kind.index * 100 + (weekday ?? daysAway ?? 0);
}

/// [workoutDays] is empty where no workout should be suggested.
List<PlannedReminder> planReminders(
  ReminderSettings settings,
  List<int> workoutDays,
) => [
  for (final kind in ReminderKind.values)
    if (settings.of(kind) case Reminder(on: true, :final hour, :final minute))
      ...switch (kind) {
        ReminderKind.workout => [
          for (final day in workoutDays)
            PlannedReminder(kind, hour, minute, weekday: day),
        ],
        ReminderKind.weigh => [
          PlannedReminder(kind, hour, minute, weekday: DateTime.sunday),
        ],
        // Scheduled again at every opening, so they only ring after a gap.
        ReminderKind.comeBack => [
          for (final days in const [2, 5, 10])
            PlannedReminder(kind, hour, minute, daysAway: days),
        ],
        _ => [PlannedReminder(kind, hour, minute)],
      },
];

/// The first time after [now] that a reminder is due.
DateTime nextTime(DateTime now, PlannedReminder reminder) {
  if (reminder.daysAway case final away?) {
    return DateTime(
      now.year,
      now.month,
      now.day + away,
      reminder.hour,
      reminder.minute,
    );
  }
  var days = reminder.weekday == null
      ? 0
      : (reminder.weekday! - now.weekday) % 7;
  DateTime at() => DateTime(
    now.year,
    now.month,
    now.day + days,
    reminder.hour,
    reminder.minute,
  );
  if (!at().isAfter(now)) days += reminder.weekday == null ? 1 : 7;
  return at();
}
