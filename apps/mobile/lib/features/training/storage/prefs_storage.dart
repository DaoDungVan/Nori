import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../../sync/changes.dart';
import '../models/training_prefs.dart';

/// The training answers of one account.
class PrefsStorage {
  const PrefsStorage(this.userId);

  final String userId;

  String get _key => 'training_prefs_$userId';

  Future<TrainingPrefs?> read() async {
    final preferences = await SharedPreferences.getInstance();
    final saved = preferences.getString(_key);
    if (saved == null) return null;
    return TrainingPrefs.fromJson(jsonDecode(saved) as Map<String, Object?>);
  }

  Future<void> write(TrainingPrefs prefs) async {
    final preferences = await SharedPreferences.getInstance();
    await preferences.setString(_key, jsonEncode(prefs.toJson()));
    Changes.tell(Setting.trainingPrefs);
  }
}
