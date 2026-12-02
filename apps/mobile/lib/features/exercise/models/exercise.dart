/// Mirrors `exerciseSchema` in packages/shared.
class Exercise {
  const Exercise({
    required this.id,
    required this.activity,
    required this.durationMinutes,
    required this.performedAt,
    this.caloriesBurnedKcal,
    this.note,
  });

  factory Exercise.fromJson(Map<String, Object?> json) => Exercise(
    id: json['id']! as String,
    activity: json['activity']! as String,
    durationMinutes: json['durationMinutes']! as int,
    caloriesBurnedKcal: json['caloriesBurnedKcal'] as int?,
    performedAt: DateTime.parse(json['performedAt']! as String),
    note: json['note'] as String?,
  );

  final String id;
  final String activity;
  final int durationMinutes;

  /// An optional estimate.
  final int? caloriesBurnedKcal;
  final DateTime performedAt;
  final String? note;

  /// Body of a create or update request; the server assigns the id.
  Map<String, Object?> toInput() => {
    'activity': activity,
    'durationMinutes': durationMinutes,
    'caloriesBurnedKcal': caloriesBurnedKcal,
    'performedAt': performedAt.toUtc().toIso8601String(),
    'note': note,
  };
}
