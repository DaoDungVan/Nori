/// What the app keeps for an account besides its records. The names are the
/// ones of `settingSchemas` in packages/shared.
enum Setting {
  trainingPrefs('training_prefs'),
  favourites('favourites'),
  plan('plan'),
  job('job'),
  theme('theme'),
  reminders('reminders'),
  avatar('avatar');

  const Setting(this.key);

  final String key;
}

/// Storage classes say here what they have just written, and whoever keeps the
/// account in step listens.
abstract final class Changes {
  static void Function(Setting setting)? listener;

  static void tell(Setting setting) => listener?.call(setting);
}
