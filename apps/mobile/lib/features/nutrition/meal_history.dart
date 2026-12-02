import 'models/meal.dart';

/// Energy eaten on one day. Null when nothing was recorded, which is not zero.
typedef DayEnergy = ({DateTime date, int? kcal});

/// A meal recorded more than once, as it was recorded last.
typedef FrequentMeal = ({Meal latest, int count});

/// The `days` days that end with `end`, oldest first.
List<DayEnergy> dailyEnergy(List<Meal> meals, DateTime end, {int days = 7}) => [
  for (var back = days - 1; back >= 0; back--)
    _energyOn(meals, DateTime(end.year, end.month, end.day - back)),
];

DayEnergy _energyOn(List<Meal> meals, DateTime date) {
  final eaten = [
    for (final meal in meals)
      if (_isOn(meal, date)) meal.caloriesKcal,
  ];
  return (
    date: date,
    kcal: eaten.isEmpty ? null : eaten.fold<int>(0, (sum, kcal) => sum + kcal),
  );
}

bool _isOn(Meal meal, DateTime date) {
  final time = meal.eatenAt.toLocal();
  return time.year == date.year &&
      time.month == date.month &&
      time.day == date.day;
}

/// Meals with the same name, however it was capitalised, most often first.
List<FrequentMeal> frequentMeals(List<Meal> meals, {int limit = 3}) {
  final byName = <String, List<Meal>>{};
  for (final meal in meals) {
    byName.putIfAbsent(meal.name.trim().toLowerCase(), () => []).add(meal);
  }
  final repeated = [
    for (final same in byName.values)
      if (same.length > 1)
        (
          latest: same.reduce((a, b) => b.eatenAt.isAfter(a.eatenAt) ? b : a),
          count: same.length,
        ),
  ];
  repeated.sort((a, b) {
    final byCount = b.count.compareTo(a.count);
    return byCount != 0
        ? byCount
        : b.latest.eatenAt.compareTo(a.latest.eatenAt);
  });
  return repeated.take(limit).toList();
}
