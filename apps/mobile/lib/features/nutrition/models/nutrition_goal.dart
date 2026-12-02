/// Mirrors `nutritionGoalSchema` in packages/shared.
class NutritionGoal {
  const NutritionGoal({required this.dailyCalorieTargetKcal});

  factory NutritionGoal.fromJson(Map<String, Object?> json) => NutritionGoal(
    dailyCalorieTargetKcal: json['dailyCalorieTargetKcal']! as int,
  );

  final int dailyCalorieTargetKcal;

  /// Body of the request. Only send it after the user has confirmed that a
  /// calorie target is suitable for them (docs/PRODUCT.md).
  Map<String, Object?> toConfirmedInput() => {
    'dailyCalorieTargetKcal': dailyCalorieTargetKcal,
    'eligibilityConfirmed': true,
  };
}
