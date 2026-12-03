import 'package:flutter/foundation.dart';

import '../../api/api_client.dart';
import '../exercise/exercise_api.dart';
import '../exercise/models/exercise.dart';
import '../nutrition/meal_photos.dart';
import '../nutrition/models/meal.dart';
import '../nutrition/models/nutrition_goal.dart';
import '../nutrition/nutrition_api.dart';

/// The records of the shown day, shared by the screens that show them.
class DayController extends ChangeNotifier {
  DayController(this.client, {required this.onUnauthorized})
    : _nutrition = NutritionApi(client),
      _exercises = ExerciseApi(client);

  /// For what is asked outside the records of a day.
  final ApiClient client;
  final NutritionApi _nutrition;
  final ExerciseApi _exercises;
  final VoidCallback onUnauthorized;
  late final photos = MealPhotos(client);

  List<Meal> meals = const [];

  /// Meals of the 30 days that end with the shown one.
  List<Meal> recentMeals = const [];
  List<Exercise> workouts = const [];
  NutritionGoal? goal;
  bool loaded = false;

  /// True until the first records of this session have arrived.
  bool opening = true;
  ApiError? error;

  int _latestLoad = 0;
  bool _disposed = false;

  /// Goes up with every load, for what loads alongside the day.
  int get generation => _latestLoad;

  /// A past day picked by the user. Null keeps following today.
  DateTime? _picked;

  static DateTime _dayOf(DateTime time) =>
      DateTime(time.year, time.month, time.day);

  /// The shown day, at midnight.
  DateTime get date => _picked ?? _dayOf(DateTime.now());

  bool get isToday => _picked == null;

  Future<void> showPreviousDay() =>
      _show(DateTime(date.year, date.month, date.day - 1));

  Future<void> showNextDay() =>
      _show(DateTime(date.year, date.month, date.day + 1));

  Future<void> _show(DateTime day) {
    _picked = day.isBefore(_dayOf(DateTime.now())) ? day : null;
    // Records of another day must not be shown under this one.
    meals = const [];
    recentMeals = const [];
    workouts = const [];
    loaded = false;
    return load();
  }

  /// When a record added now belongs: the shown day, at this time of day.
  DateTime timeForNewRecord() {
    final now = DateTime.now();
    final day = date;
    return DateTime(
      day.year,
      day.month,
      day.day,
      now.hour,
      now.minute,
      now.second,
    );
  }

  int get eatenKcal => meals.fold(0, (sum, meal) => sum + meal.caloriesKcal);

  int get burnedKcal => workouts.fold(
    0,
    (sum, workout) => sum + (workout.caloriesBurnedKcal ?? 0),
  );

  int get activeMinutes =>
      workouts.fold(0, (sum, workout) => sum + workout.durationMinutes);

  Set<MuscleGroup> get trainedGroups => {
    for (final workout in workouts) ...workout.muscleGroups,
  };

  Future<void> load() async {
    final load = ++_latestLoad;
    final from = date;
    final to = DateTime(from.year, from.month, from.day + 1);
    error = null;
    _notify();
    try {
      final meals = _nutrition.meals(from, to);
      final workouts = _exercises.exercises(from, to);
      final goal = _nutrition.goal();
      // The server answers ranges of up to 31 days.
      final recent = _nutrition.meals(
        DateTime(from.year, from.month, from.day - 29),
        to,
      );
      await Future.wait<Object?>([meals, workouts, goal, recent]);
      final (newMeals, newWorkouts, newGoal) = (
        await meals,
        await workouts,
        await goal,
      );
      final newRecent = await recent;
      if (load != _latestLoad) return;
      this.meals = newMeals;
      recentMeals = newRecent;
      this.workouts = newWorkouts;
      this.goal = newGoal;
      loaded = true;
      opening = false;
    } on ApiException catch (exception) {
      if (load != _latestLoad) return;
      error = exception.error;
    }
    _notify();
    if (error == ApiError.unauthorized) onUnauthorized();
  }

  /// The id of the new meal.
  Future<String?> addMeal(Meal meal) async {
    String? id;
    await _change(() async => id = await _nutrition.addMeal(meal));
    return id;
  }

  Future<void> updateMeal(Meal meal) =>
      _change(() => _nutrition.updateMeal(meal));

  Future<void> deleteMeal(String id) =>
      _change(() => _nutrition.deleteMeal(id));

  Future<void> addWorkout(Exercise workout) =>
      _change(() => _exercises.add(workout));

  Future<void> updateWorkout(Exercise workout) =>
      _change(() => _exercises.update(workout));

  Future<void> deleteWorkout(String id) => _change(() => _exercises.delete(id));

  Future<void> setGoal(NutritionGoal goal) =>
      _change(() => _nutrition.setGoal(goal));

  Future<void> deleteGoal() => _change(_nutrition.deleteGoal);

  /// Rethrows, so that the form that asked for the change can explain.
  Future<void> _change(Future<void> Function() request) async {
    try {
      await request();
    } on ApiException catch (exception) {
      if (exception.error == ApiError.unauthorized) onUnauthorized();
      rethrow;
    }
    await load();
  }

  void _notify() {
    if (!_disposed) notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}
