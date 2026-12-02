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
