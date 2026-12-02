import 'package:flutter/material.dart';

import 'storage/theme_storage.dart';

/// The look the app is shown in: light, dark or whatever the system uses.
class ThemeController extends ValueNotifier<ThemeMode> {
  ThemeController([this._storage = const ThemeStorage()])
    : super(ThemeMode.system);

  final ThemeStorage _storage;
  bool _picked = false;

  Future<void> load() async {
    final saved = await _storage.read();
    // A choice made while reading wins over the stored one.
    if (!_picked) value = saved;
  }

  Future<void> pick(ThemeMode mode) {
    _picked = true;
    value = mode;
    return _storage.write(mode);
  }
}

/// Hands the controller to the screens below.
class ThemeScope extends InheritedNotifier<ThemeController> {
  const ThemeScope({
    required ThemeController controller,
    required super.child,
    super.key,
  }) : super(notifier: controller);

  static ThemeController? maybeOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<ThemeScope>()?.notifier;
}
