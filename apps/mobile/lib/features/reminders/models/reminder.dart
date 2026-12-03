/// Everything Nori can remind about, in the order shown.
enum ReminderKind {
  workout(17, 30),
  breakfast(7, 30),
  lunch(12, 0),
  dinner(19, 0),
  water(15, 0),
  checkIn(8, 0),
  bedtime(22, 30),
  weigh(8, 30),
  comeBack(19, 0);

  const ReminderKind(this.hour, this.minute);

  /// The time until the person picks another one.
  final int hour;
  final int minute;
}

/// One reminder: on or off, and at what time.
class Reminder {
  const Reminder({required this.on, required this.hour, required this.minute});

  final bool on;
  final int hour;
  final int minute;

  Reminder copyWith({bool? on, int? hour, int? minute}) => Reminder(
    on: on ?? this.on,
    hour: hour ?? this.hour,
    minute: minute ?? this.minute,
  );
}

/// What the person chose. Kinds never touched are off at their default time.
class ReminderSettings {
  const ReminderSettings([this._chosen = const {}]);

  factory ReminderSettings.fromJson(Map<String, Object?> json) {
    final chosen = <ReminderKind, Reminder>{};
    for (final kind in ReminderKind.values) {
      if (json[kind.name] case {
        'on': final bool on,
        'hour': final int hour,
        'minute': final int minute,
      }) {
        chosen[kind] = Reminder(on: on, hour: hour, minute: minute);
      }
    }
    return ReminderSettings(chosen);
  }

  final Map<ReminderKind, Reminder> _chosen;

  Reminder of(ReminderKind kind) =>
      _chosen[kind] ??
      Reminder(on: false, hour: kind.hour, minute: kind.minute);

  ReminderSettings change(ReminderKind kind, Reminder reminder) =>
      ReminderSettings({..._chosen, kind: reminder});

  bool get anyOn => ReminderKind.values.any((kind) => of(kind).on);

  bool get allOn => ReminderKind.values.every((kind) => of(kind).on);

  ReminderSettings turnAll(bool on) => ReminderSettings({
    for (final kind in ReminderKind.values) kind: of(kind).copyWith(on: on),
  });

  Map<String, Object?> toJson() => {
    for (final MapEntry(:key, :value) in _chosen.entries)
      key.name: {'on': value.on, 'hour': value.hour, 'minute': value.minute},
  };
}
