/// Mirrors `sleepSchema` in packages/shared.
class Sleep {
  const Sleep({
    required this.id,
    required this.bedAt,
    required this.wokeAt,
    required this.quality,
  });

  factory Sleep.fromJson(Map<String, Object?> json) => Sleep(
    id: json['id']! as String,
    bedAt: DateTime.parse(json['bedAt']! as String).toLocal(),
    wokeAt: DateTime.parse(json['wokeAt']! as String).toLocal(),
    quality: json['quality']! as int,
  );

  /// The night that ended on [day], from the two clock times. A bed time that
  /// is not before waking was the evening before.
  factory Sleep.onNight(
    DateTime day, {
    required (int, int) bed,
    required (int, int) wake,
    required int quality,
    String id = '',
  }) {
    DateTime at(int offset, (int, int) time) =>
        DateTime(day.year, day.month, day.day + offset, time.$1, time.$2);
    final woke = at(0, wake);
    final sameDay = at(0, bed);
    return Sleep(
      id: id,
      bedAt: sameDay.isBefore(woke) ? sameDay : at(-1, bed),
      wokeAt: woke,
      quality: quality,
    );
  }

  final String id;
  final DateTime bedAt;

  /// The night belongs to the day of waking up.
  final DateTime wokeAt;

  /// 1 is very poor, 5 very good.
  final int quality;

  Duration get length => wokeAt.difference(bedAt);

  /// Body of a create or update request; the server assigns the id.
  Map<String, Object?> toInput() => {
    'bedAt': bedAt.toUtc().toIso8601String(),
    'wokeAt': wokeAt.toUtc().toIso8601String(),
    'quality': quality,
  };
}
