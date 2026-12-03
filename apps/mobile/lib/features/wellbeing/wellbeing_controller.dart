import 'dart:async';

import 'package:flutter/foundation.dart';

import '../../api/api_client.dart';
import '../home/day_controller.dart';
import 'advice.dart';
import 'models/mood.dart';
import 'models/sleep.dart';
import 'wellbeing_api.dart';

/// Mood and sleep of the shown day. Kept apart from the other records, so that
/// a failure here leaves meals and workouts usable.
class WellbeingController extends ChangeNotifier {
  WellbeingController(
    ApiClient client, {
    required this.day,
    required this.onUnauthorized,
  }) : _api = WellbeingApi(client) {
    day.addListener(_follow);
  }

  final WellbeingApi _api;
  final DayController day;
  final VoidCallback onUnauthorized;

  /// The latest of the day, or null when nothing was recorded.
  Mood? mood;
  Sleep? sleep;

  /// The latest night before the shown day, within its week.
  Sleep? lastSleep;

  /// The seven days that end with the shown one.
  List<DayCheck> week = const [];
  bool loaded = false;
  ApiError? error;

  bool _recordingMood = false;
  bool _repeatingNight = false;
  int _seenLoad = 0;
  int _latestLoad = 0;
  DateTime? _shown;
  bool _disposed = false;

  /// Loads again whenever the day does: another date, a pull or a resume.
  void _follow() {
    if (day.generation == _seenLoad) return;
    _seenLoad = day.generation;
    load();
  }

  Future<void> load() async {
    final load = ++_latestLoad;
    final from = day.date;
    final to = DateTime(from.year, from.month, from.day + 1);
    // Records of another day must not be shown under this one.
    if (_shown != from) {
      _shown = from;
      mood = null;
      sleep = null;
      lastSleep = null;
      week = const [];
      loaded = false;
    }
    error = null;
    _notify();
    try {
      final since = DateTime(from.year, from.month, from.day - 6);
      final (moods, sleeps) = await (
        _api.moods(since, to),
        _api.sleeps(since, to),
      ).wait;
      if (load != _latestLoad) return;
      mood = moodOn(from, moods);
      sleep = sleepOn(from, sleeps);
      lastSleep = sleeps
          .where((one) => one.wokeAt.toLocal().isBefore(from))
          .lastOrNull;
      week = weekChecks(from, moods, sleeps);
      loaded = true;
    } on ParallelWaitError<Object?, (AsyncError?, AsyncError?)> catch (failed) {
      if (load != _latestLoad) return;
      final cause = (failed.errors.$1 ?? failed.errors.$2)?.error;
      error = cause is ApiException ? cause.error : ApiError.server;
    }
    _notify();
    if (error == ApiError.unauthorized) onUnauthorized();
  }

  /// One tap records the mood of the day, or changes it.
  Future<void> setMood(int level) async {
    // A second tap before the first is saved would record the day twice.
    if (_recordingMood) return;
    _recordingMood = true;
    try {
      await _change(
        () => _api.saveMood(
          Mood(
            id: mood?.id ?? '',
            level: level,
            loggedAt: mood?.loggedAt ?? day.timeForNewRecord(),
            note: mood?.note,
          ),
        ),
      );
    } finally {
      _recordingMood = false;
    }
  }

  Future<void> saveSleep(Sleep sleep) => _change(() => _api.saveSleep(sleep));

  /// Records the shown day with the times of [lastSleep]; only how it was is
  /// asked.
  Future<void> repeatLastNight(int quality) async {
    final last = lastSleep;
    if (last == null || _repeatingNight) return;
    _repeatingNight = true;
    final bed = last.bedAt.toLocal();
    final wake = last.wokeAt.toLocal();
    try {
      await saveSleep(
        Sleep.onNight(
          day.date,
          bed: (bed.hour, bed.minute),
          wake: (wake.hour, wake.minute),
          quality: quality,
        ),
      );
    } finally {
      _repeatingNight = false;
    }
  }

  Future<void> deleteMood(String id) => _change(() => _api.deleteMood(id));

  Future<void> deleteSleep(String id) => _change(() => _api.deleteSleep(id));

  /// Rethrows, so that whoever asked for the change can explain.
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
    day.removeListener(_follow);
    super.dispose();
  }
}
