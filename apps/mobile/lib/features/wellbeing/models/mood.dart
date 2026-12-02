/// Mirrors `moodSchema` in packages/shared.
class Mood {
  const Mood({
    required this.id,
    required this.level,
    required this.loggedAt,
    this.note,
  });

  factory Mood.fromJson(Map<String, Object?> json) => Mood(
    id: json['id']! as String,
    level: json['mood']! as int,
    loggedAt: DateTime.parse(json['loggedAt']! as String),
    note: json['note'] as String?,
  );

  final String id;

  /// 1 is very bad, 5 very good.
  final int level;
  final DateTime loggedAt;
  final String? note;

  /// Body of a create or update request; the server assigns the id.
  Map<String, Object?> toInput() => {
    'mood': level,
    'loggedAt': loggedAt.toUtc().toIso8601String(),
    'note': note,
  };
}
