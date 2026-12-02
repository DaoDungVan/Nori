import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

/// The data routes of apps/api, kept in memory.
class FakeServer {
  final meals = <Map<String, Object?>>[];
  final exercises = <Map<String, Object?>>[];
  Map<String, Object?>? goal;
  final requests = <http.Request>[];

  /// When set, every request is answered with this status.
  int? failWith;

  late final client = MockClient(handle);

  Future<http.Response> handle(http.Request request) async {
    requests.add(request);
    final status = failWith;
    if (status != null) return _json({}, status);

    final [_, resource, ...rest] = request.url.pathSegments;
    if (resource == 'nutrition-goal') return _goal(request);

    final records = resource == 'meals' ? meals : exercises;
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
        (record['eatenAt'] ?? record['performedAt'])! as String,
      );
      return !time.isBefore(from) && time.isBefore(to);
    }

    return records.where(inside).toList();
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

  Map<String, Object?> _body(http.Request request) =>
      jsonDecode(request.body) as Map<String, Object?>;

  http.Response _json(Object body, [int status = 200]) => http.Response.bytes(
    utf8.encode(jsonEncode(body)),
    status,
    headers: {'content-type': 'application/json; charset=utf-8'},
  );
}
