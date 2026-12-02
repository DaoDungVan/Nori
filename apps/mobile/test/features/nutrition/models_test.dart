import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:nori/features/nutrition/models/meal.dart';
import 'package:nori/features/nutrition/models/nutrition_goal.dart';

void main() {
  test('reads a meal from the API and writes it back', () {
    final meal = Meal.fromJson(
      jsonDecode(
        '{"id":"a","mealType":"lunch","name":"Cơm gà","caloriesKcal":650,'
        '"eatenAt":"2026-12-01T05:00:00.000Z","note":null}',
      ) as Map<String, Object?>,
    );

    expect(meal.mealType, MealType.lunch);
    expect(meal.eatenAt, DateTime.utc(2026, 12, 1, 5));
    expect(meal.toInput(), {
      'mealType': 'lunch',
      'name': 'Cơm gà',
      'caloriesKcal': 650,
      'eatenAt': '2026-12-01T05:00:00.000Z',
      'note': null,
    });
  });

  test('reads a calorie target and sends it with the confirmation', () {
    final goal = NutritionGoal.fromJson({'dailyCalorieTargetKcal': 1600});

    expect(goal.toConfirmedInput(), {
      'dailyCalorieTargetKcal': 1600,
      'eligibilityConfirmed': true,
    });
  });
}
