import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../../training/models/training_prefs.dart';
import '../changes.dart';

/// The device's copy of the account's settings, in the shape the server takes,
/// and which of them it has not received yet.
class DeviceSettingsStorage {
  const DeviceSettingsStorage(this.userId);

  final String userId;

  String get _unsent => 'unsent_settings_$userId';

  /// The keys the storage class of each feature uses.
  String _key(Setting setting) => switch (setting) {
    Setting.trainingPrefs => 'training_prefs_$userId',
    Setting.favourites => 'training_favourites_$userId',
    Setting.plan => 'training_plan_$userId',
    Setting.job => 'daily_job_$userId',
    Setting.theme => 'theme_mode',
    Setting.reminders => 'reminders_$userId',
    Setting.avatar => 'avatar_$userId',
  };

  /// Null where this device has nothing, or it cannot be read.
  Future<Map<String, Object?>?> read(Setting setting) async {
    final preferences = await SharedPreferences.getInstance();
    final saved = preferences.get(_key(setting));
    if (saved == null) return null;
    try {
      Map<String, Object?> json() =>
          jsonDecode(saved as String) as Map<String, Object?>;
      return switch (setting) {
        // Rewritten, so that answers saved by an older version still fit.
        Setting.trainingPrefs => TrainingPrefs.fromJson(json()).toJson(),
        Setting.plan || Setting.reminders => json(),
        Setting.favourites => {
          'ids': [
            for (final id in preferences.getStringList(_key(setting))!)
              int.parse(id),
          ],
        },
        Setting.job => {'job': saved},
        Setting.theme => {'mode': saved},
        Setting.avatar => {'image': saved},
      };
    } on Object {
      return null;
    }
  }

  Future<void> write(Setting setting, Map<String, Object?> value) async {
    final preferences = await SharedPreferences.getInstance();
    final key = _key(setting);
    switch (setting) {
      case Setting.trainingPrefs || Setting.plan || Setting.reminders:
        await preferences.setString(key, jsonEncode(value));
      case Setting.favourites:
        await preferences.setStringList(key, [
          for (final id in value['ids']! as List<Object?>) '$id',
        ]);
      case Setting.job:
        await preferences.setString(key, value['job']! as String);
      case Setting.theme:
        await preferences.setString(key, value['mode']! as String);
      case Setting.avatar:
        await preferences.setString(key, value['image']! as String);
    }
  }

  Future<Set<Setting>> unsent() async {
    final preferences = await SharedPreferences.getInstance();
    final names = preferences.getStringList(_unsent) ?? const [];
    return {
      for (final setting in Setting.values)
        if (names.contains(setting.key)) setting,
    };
  }

  Future<void> mark(Setting setting, {required bool unsent}) async {
    final preferences = await SharedPreferences.getInstance();
    final names = {...preferences.getStringList(_unsent) ?? const <String>[]};
    unsent ? names.add(setting.key) : names.remove(setting.key);
    await preferences.setStringList(_unsent, [...names]);
  }
}
