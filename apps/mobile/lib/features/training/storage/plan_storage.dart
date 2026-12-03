import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../../sync/changes.dart';

/// The plan of one day: exercise id and how many times it was added.
class DayPlan {
  const DayPlan({this.day = '', this.items = const {}, this.light = false});

  /// "2026-12-03", or empty when there is none.
  final String day;
  final Map<int, int> items;

  /// The easier version picked on a tired day.
  final bool light;
}

class PlanStorage {
  const PlanStorage(this.userId);

  final String userId;

  String get _key => 'training_plan_$userId';

  /// Items are kept in the order they were added.
  Future<DayPlan> read() async {
    final preferences = await SharedPreferences.getInstance();
    final saved = preferences.getString(_key);
    if (saved == null) return const DayPlan();
    final json = jsonDecode(saved);
    // A plan saved without its day could be from any day.
    if (json is! Map<String, Object?>) return const DayPlan();
    return DayPlan(
      day: json['day']! as String,
      light: json['light']! as bool,
      items: {
        for (final item in json['items']! as List<Object?>)
          (item! as Map<String, Object?>)['id']! as int:
              (item as Map<String, Object?>)['times']! as int,
      },
    );
  }

  Future<void> write(DayPlan plan) async {
    final preferences = await SharedPreferences.getInstance();
    await preferences.setString(
      _key,
      jsonEncode({
        'day': plan.day,
        'light': plan.light,
        'items': [
          for (final MapEntry(:key, :value) in plan.items.entries)
            {'id': key, 'times': value},
        ],
      }),
    );
    Changes.tell(Setting.plan);
  }
}
