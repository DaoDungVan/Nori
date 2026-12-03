import 'dart:ui';

import '../../l10n/app_localizations.dart';
import '../training/models/training_prefs.dart';
import '../training/plan_builder.dart';
import '../training/storage/prefs_storage.dart';
import 'reminder_notifier.dart';
import 'reminder_schedule.dart';
import 'reminder_texts.dart';
import 'storage/reminder_storage.dart';

/// Keeps what the phone has scheduled in step with what was chosen.
class Reminders {
  const Reminders({this.notifier = const PhoneNotifier()});

  final ReminderNotifier notifier;

  /// The weekdays a workout is reminded on. Empty where a professional should
  /// be asked first.
  static List<int> workoutDays(TrainingPrefs? prefs) {
    final answers = prefs ?? TrainingPrefs.beginner;
    return answers.needsAdvice ? const [] : trainingWeekdays(answers.days);
  }

  /// False where the phone refused. Does nothing before a first choice.
  /// [ask] asks for permission first, for choices brought from another install.
  Future<bool> sync(String userId, {bool ask = false}) async {
    if (!notifier.supported) return true;
    try {
      final settings = await ReminderStorage(userId).read();
      if (settings == null) return true;
      if (ask && settings.anyOn) await notifier.askPermission();
      final prefs = await PrefsStorage(userId).read();
      final l10n = lookupAppLocalizations(const Locale('vi'));
      await notifier.replace([
        for (final one in planReminders(settings, workoutDays(prefs)))
          (
            plan: one,
            title: reminderTitle(l10n, one.kind),
            body: reminderBody(l10n, one.kind),
          ),
      ]);
      return true;
    } on Object {
      return false;
    }
  }

  /// Nothing is left to ring once signed out.
  Future<void> clear(String userId) async {
    if (!notifier.supported) return;
    try {
      if (await ReminderStorage(userId).read() == null) return;
      await notifier.cancelAll();
    } on Object {
      // Signing out must go on.
    }
  }
}
