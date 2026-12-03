import '../../api/api_client.dart';
import 'models/meal.dart';
import 'models/meal_guess.dart';
import 'models/nutrition_goal.dart';

class NutritionApi {
  const NutritionApi(this._client);

  final ApiClient _client;

  Future<List<Meal>> meals(DateTime from, DateTime to) async {
    final body = await _client.get('meals', query: rangeQuery(from, to));
    if (body case {'items': final List<Object?> items}) {
      return [
        for (final item in items) Meal.fromJson(item! as Map<String, Object?>),
      ];
    }
    throw const ApiException(ApiError.server);
  }

  /// The id the server gave the meal.
  Future<String?> addMeal(Meal meal) async {
    final body = await _client.post('meals', meal.toInput());
    return body is Map ? body['id'] as String? : null;
  }

  Future<void> updateMeal(Meal meal) =>
      _client.patch('meals/${meal.id}', meal.toInput());

  Future<void> deleteMeal(String id) => _client.delete('meals/$id');

  /// False when the server has no model set up or the user may be a child.
  Future<bool> canEstimate() async {
    final body = await _client.get('meal-estimate');
    return body is Map && body['available'] == true;
  }

  Future<List<MealGuess>> estimate(String text) async {
    final body = await _client.post('meal-estimate', {'text': text});
    if (body case {'items': final List<Object?> items}) {
      return [
        for (final item in items)
          MealGuess.fromJson(item! as Map<String, Object?>),
      ];
    }
    throw const ApiException(ApiError.server);
  }

  /// Null when the user has not set a target.
  Future<NutritionGoal?> goal() async {
    final body = await _client.get('nutrition-goal');
    return body == null
        ? null
        : NutritionGoal.fromJson(body as Map<String, Object?>);
  }

  Future<void> setGoal(NutritionGoal goal) =>
      _client.put('nutrition-goal', goal.toConfirmedInput());

  Future<void> deleteGoal() => _client.delete('nutrition-goal');
}
