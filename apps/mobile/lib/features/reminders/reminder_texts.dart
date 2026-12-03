import '../../l10n/app_localizations.dart';
import 'models/reminder.dart';

String reminderTitle(AppLocalizations l10n, ReminderKind kind) =>
    switch (kind) {
      ReminderKind.workout => l10n.reminderWorkout,
      ReminderKind.breakfast => l10n.reminderBreakfast,
      ReminderKind.lunch => l10n.reminderLunch,
      ReminderKind.dinner => l10n.reminderDinner,
      ReminderKind.water => l10n.reminderWater,
      ReminderKind.checkIn => l10n.reminderCheckIn,
      ReminderKind.bedtime => l10n.reminderBedtime,
      ReminderKind.weigh => l10n.reminderWeigh,
      ReminderKind.comeBack => l10n.reminderComeBack,
    };

/// Shown on the lock screen, so it never carries anything the person typed.
String reminderBody(AppLocalizations l10n, ReminderKind kind) => switch (kind) {
  ReminderKind.workout => l10n.reminderWorkoutBody,
  ReminderKind.breakfast ||
  ReminderKind.lunch ||
  ReminderKind.dinner => l10n.reminderMealBody,
  ReminderKind.water => l10n.reminderWaterBody,
  ReminderKind.checkIn => l10n.reminderCheckInBody,
  ReminderKind.bedtime => l10n.reminderBedtimeBody,
  ReminderKind.weigh => l10n.reminderWeighBody,
  ReminderKind.comeBack => l10n.reminderComeBackBody,
};
