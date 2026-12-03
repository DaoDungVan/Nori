/// Mirrors `mealSchema` in packages/shared.
enum MealType { breakfast, lunch, dinner, snack }

class Meal {
  const Meal({
    required this.id,
    required this.mealType,
    required this.name,
    required this.caloriesKcal,
    required this.eatenAt,
    this.note,
    this.hasPhoto = false,
  });

  factory Meal.fromJson(Map<String, Object?> json) => Meal(
    id: json['id']! as String,
    mealType: MealType.values.byName(json['mealType']! as String),
    name: json['name']! as String,
    caloriesKcal: json['caloriesKcal']! as int,
    eatenAt: DateTime.parse(json['eatenAt']! as String),
    note: json['note'] as String?,
    hasPhoto: json['hasPhoto'] as bool? ?? false,
  );

  final String id;
  final MealType mealType;
  final String name;

  /// An estimate entered by the user.
  final int caloriesKcal;
  final DateTime eatenAt;
  final String? note;

  /// Set by the server; the picture is asked for on its own.
  final bool hasPhoto;

  /// Body of a create or update request; the server assigns the id.
  Map<String, Object?> toInput() => {
    'mealType': mealType.name,
    'name': name,
    'caloriesKcal': caloriesKcal,
    'eatenAt': eatenAt.toUtc().toIso8601String(),
    'note': note,
  };
}
