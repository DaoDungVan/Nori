import 'dart:async';

import 'package:flutter/foundation.dart';

import '../reminders/reminders.dart';
import 'models/training_prefs.dart';
import 'storage/favourites_storage.dart';
import 'storage/plan_storage.dart';
import 'storage/prefs_storage.dart';

/// Favourites, today's plan and the training answers, all on the device.
class TrainingController extends ChangeNotifier {
  TrainingController(String userId, {this._now = DateTime.now})
    : _userId = userId,
      _favourites = FavouritesStorage(userId),
      _planStorage = PlanStorage(userId),
      _prefs = PrefsStorage(userId);

  final String _userId;
  final DateTime Function() _now;
  final FavouritesStorage _favourites;
  final PlanStorage _planStorage;
  final PrefsStorage _prefs;

  Set<int> favourites = {};
  TrainingPrefs? prefs;
  bool loaded = false;
  DayPlan _plan = const DayPlan();
  bool _disposed = false;

  String get _today => _now().toIso8601String().substring(0, 10);

  /// A plan is for one day: yesterday's is not carried over.
  bool get _current => _plan.day == _today;

  /// Exercise id to how many times it was added.
  Map<int, int> get plan => _current ? _plan.items : const {};

  /// Whether today's plan is the easier version.
  bool get light => _current && _plan.light;

  /// The answers as they apply to today's plan. Without answers an easier
  /// plan starts from what a beginner gets.
  TrainingPrefs? get planPrefs =>
      light ? (prefs ?? TrainingPrefs.beginner).eased() : prefs;

  Future<void> load() async {
    try {
      favourites = await _favourites.read();
      _plan = await _planStorage.read();
      prefs = await _prefs.read();
    } on Object {
      // Unreadable settings must not take the training tab down; it starts
      // empty and the next change writes them again.
    }
    loaded = true;
    _notify();
  }

  Future<void> toggleFavourite(int id) {
    favourites = favourites.contains(id)
        ? ({...favourites}..remove(id))
        : {...favourites, id};
    _notify();
    return _favourites.write(favourites);
  }

  /// Adding an exercise twice raises its count.
  /// A plan begun on a tired day starts as the easier version.
  Future<void> add(int id, {bool tired = false}) => _setPlan({
    ...plan,
    id: (plan[id] ?? 0) + 1,
  }, light: plan.isEmpty ? tired : light);

  Future<void> lighten() => _setPlan(plan, light: true);

  Future<void> remove(int id) => _setPlan({...plan}..remove(id), light: light);

  Future<void> clearPlan() => _setPlan({});

  /// Replaces the plan with a suggested session.
  Future<void> usePlan(Iterable<int> ids, {bool light = false}) =>
      _setPlan({for (final id in ids) id: 1}, light: light);

  Future<void> savePrefs(TrainingPrefs value) async {
    prefs = value;
    _notify();
    await _prefs.write(value);
    // The workout reminder follows the training days.
    unawaited(const Reminders().sync(_userId));
  }

  Future<void> _setPlan(Map<int, int> items, {bool light = false}) {
    _plan = DayPlan(day: _today, items: items, light: light);
    _notify();
    return _planStorage.write(_plan);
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
