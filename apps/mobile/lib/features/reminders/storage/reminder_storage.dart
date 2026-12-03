import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../../sync/changes.dart';
import '../models/reminder.dart';

/// The reminder choices of one account.
class ReminderStorage {
  const ReminderStorage(this.userId);

  final String userId;

  String get _key => 'reminders_$userId';

  /// Null where nothing has been chosen yet, or it cannot be read.
  Future<ReminderSettings?> read() async {
    final preferences = await SharedPreferences.getInstance();
    final saved = preferences.getString(_key);
    if (saved == null) return null;
    try {
      return ReminderSettings.fromJson(
        jsonDecode(saved) as Map<String, Object?>,
      );
    } on Object {
      return null;
    }
  }

  Future<void> write(ReminderSettings settings) async {
    final preferences = await SharedPreferences.getInstance();
    await preferences.setString(_key, jsonEncode(settings.toJson()));
    Changes.tell(Setting.reminders);
  }
}
