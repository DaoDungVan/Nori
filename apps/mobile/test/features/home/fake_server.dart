import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

/// The data routes of apps/api, kept in memory.
class FakeServer {
  final meals = <Map<String, Object?>>[];
  final exercises = <Map<String, Object?>>[];
  final moods = <Map<String, Object?>>[];
  final sleeps = <Map<String, Object?>>[];

  /// Meal id to the picture sent for it.
  final photos = <String, String>{};

  /// What is kept for the account besides its records.
  final settings = <String, Object?>{};
  Map<String, Object?>? goal;

  /// Null stands for someone who has not entered measurements yet.
  Map<String, Object?>? profile = {
    'heightCm': 170,
    'weightKg': 65,
    'birthYear': 2004,
    'sex': 'male',
    'activityLevel': 'mostly_sitting',
    'estimate': estimate,
  };

  static const estimate = <String, Object?>{
    'restingKcal': 1608,
    'dailyBurnKcal': 1929,
    'loseTargetKcal': 1430,
    'maintainTargetKcal': 1930,
    'limit': null,
  };

  /// What a new profile is answered with.
  Map<String, Object?> nextEstimate = estimate;
  final requests = <http.Request>[];

  /// When set, every request is answered with this status.
  int? failWith;

  /// Routes that answer with a server error.
  final failing = <String>{};

  /// What the meal estimate route answers.
  bool canEstimate = false;
  String? guessedLevel;
  List<Map<String, Object?>> guesses = const [];

  late final client = MockClient(handle);

  Future<http.Response> handle(http.Request request) async {
    requests.add(request);
    final status = failWith;
    if (status != null) return _json({}, status);

    final [_, resource, ...rest] = request.url.pathSegments;
    if (failing.contains(resource)) return _json({}, 500);
    if (resource == 'nutrition-goal') return _goal(request);
    if (resource == 'body-profile') return _profile(request);
    if (resource == 'activity-level') return _json({'level': guessedLevel});
    if (resource == 'settings') {
      if (rest.isEmpty) return _json({'items': settings});
      request.method == 'PUT'
          ? settings[rest.single] = _body(request)
          : settings.remove(rest.single);
      return http.Response('', 204);
    }
    if (resource == 'meals' && rest.length == 2) {
      return _photo(request, rest.first);
    }
    if (resource == 'meal-estimate') {
      return _json(
        request.method == 'GET'
            ? {'available': canEstimate}
            : {'items': guesses},
      );
    }

    final records = switch (resource) {
      'meals' => meals,
      'moods' => moods,
      'sleeps' => sleeps,
      _ => exercises,
    };
    switch (request.method) {
      case 'POST':
        final record = {..._body(request), 'id': 'new-${records.length}'};
        records.add(record);
        return _json(record, 201);
      case 'PATCH':
        final record = records.firstWhere((r) => r['id'] == rest.single);
        record.addAll(_body(request));
        return _json(record);
      case 'DELETE':
        records.removeWhere((record) => record['id'] == rest.single);
        return http.Response('', 204);
      default:
        return _json({'items': _within(records, request.url.queryParameters)});
    }
  }

  List<Map<String, Object?>> _within(
    List<Map<String, Object?>> records,
    Map<String, String> query,
  ) {
    final from = DateTime.parse(query['from']!);
    final to = DateTime.parse(query['to']!);
    bool inside(Map<String, Object?> record) {
      final time = DateTime.parse(
        (record['eatenAt'] ??
                record['performedAt'] ??
                record['loggedAt'] ??
                record['wokeAt'])!
            as String,
      );
      return !time.isBefore(from) && time.isBefore(to);
    }

    return records.where(inside).toList();
  }

  http.Response _photo(http.Request request, String mealId) {
    final meal = meals.firstWhere((meal) => meal['id'] == mealId);
    switch (request.method) {
      case 'PUT':
        photos[mealId] = _body(request)['image']! as String;
        meal['hasPhoto'] = true;
        return http.Response('', 204);
      case 'DELETE':
        photos.remove(mealId);
        meal['hasPhoto'] = false;
        return http.Response('', 204);
      default:
        final image = photos[mealId];
        return image == null ? _json({}, 404) : _json({'image': image});
    }
  }

  http.Response _goal(http.Request request) {
    if (request.method == 'PUT') {
      goal = {
        'dailyCalorieTargetKcal': _body(request)['dailyCalorieTargetKcal'],
      };
    }
    final current = goal;
    return current == null ? _json({}, 404) : _json(current);
  }

  http.Response _profile(http.Request request) {
    if (request.method == 'DELETE') {
      profile = null;
      return http.Response('', 204);
    }
    if (request.method == 'PUT') {
      profile = {..._body(request), 'estimate': nextEstimate};
    }
    final current = profile;
    return current == null ? _json({}, 404) : _json(current);
  }

  Map<String, Object?> _body(http.Request request) =>
      jsonDecode(request.body) as Map<String, Object?>;

  http.Response _json(Object body, [int status = 200]) => http.Response.bytes(
    utf8.encode(jsonEncode(body)),
    status,
    headers: {'content-type': 'application/json; charset=utf-8'},
  );
}
