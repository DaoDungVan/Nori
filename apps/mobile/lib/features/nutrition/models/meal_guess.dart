/// Mirrors an item of `mealEstimateSchema` in packages/shared.
class MealGuess {
  const MealGuess({required this.name, required this.caloriesKcal});

  factory MealGuess.fromJson(Map<String, Object?> json) => MealGuess(
    name: json['name']! as String,
    caloriesKcal: json['caloriesKcal']! as int,
  );

  final String name;
  final int caloriesKcal;
}
