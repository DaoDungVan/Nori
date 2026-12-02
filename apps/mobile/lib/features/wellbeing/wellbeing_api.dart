import '../../api/api_client.dart';
import 'models/mood.dart';
import 'models/sleep.dart';

class WellbeingApi {
  const WellbeingApi(this._client);

  final ApiClient _client;

  Future<List<Mood>> moods(DateTime from, DateTime to) async =>
      (await _list('moods', from, to)).map(Mood.fromJson).toList();

  Future<List<Sleep>> sleeps(DateTime from, DateTime to) async =>
      (await _list('sleeps', from, to)).map(Sleep.fromJson).toList();

  /// An empty id is a record the server does not have yet.
  Future<void> saveMood(Mood mood) => mood.id.isEmpty
      ? _client.post('moods', mood.toInput())
      : _client.patch('moods/${mood.id}', mood.toInput());

  Future<void> saveSleep(Sleep sleep) => sleep.id.isEmpty
      ? _client.post('sleeps', sleep.toInput())
      : _client.patch('sleeps/${sleep.id}', sleep.toInput());

  Future<void> deleteMood(String id) => _client.delete('moods/$id');

  Future<void> deleteSleep(String id) => _client.delete('sleeps/$id');

  Future<List<Map<String, Object?>>> _list(
    String path,
    DateTime from,
    DateTime to,
  ) async {
    final body = await _client.get(path, query: rangeQuery(from, to));
    if (body case {'items': final List<Object?> items}) {
      return [for (final item in items) item! as Map<String, Object?>];
    }
    throw const ApiException(ApiError.server);
  }
}
