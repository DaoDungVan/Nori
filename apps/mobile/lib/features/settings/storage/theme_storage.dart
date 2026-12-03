import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../sync/changes.dart';

/// Remembers the chosen look.
class ThemeStorage {
  const ThemeStorage();

  static const _key = 'theme_mode';

  /// Follows the system until the user has chosen.
  Future<ThemeMode> read() async {
    final preferences = await SharedPreferences.getInstance();
    final saved = preferences.getString(_key);
    return ThemeMode.values.asNameMap()[saved] ?? ThemeMode.system;
  }

  Future<void> write(ThemeMode mode) async {
    final preferences = await SharedPreferences.getInstance();
    await preferences.setString(_key, mode.name);
    Changes.tell(Setting.theme);
  }
}
