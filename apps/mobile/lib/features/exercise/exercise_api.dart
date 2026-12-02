import '../../api/api_client.dart';
import 'models/exercise.dart';

class ExerciseApi {
  const ExerciseApi(this._client);

  final ApiClient _client;

  Future<List<Exercise>> exercises(DateTime from, DateTime to) async {
    final body = await _client.get('exercises', query: rangeQuery(from, to));
    if (body case {'items': final List<Object?> items}) {
      return [
        for (final item in items)
          Exercise.fromJson(item! as Map<String, Object?>),
      ];
    }
    throw const ApiException(ApiError.server);
  }

  Future<void> add(Exercise exercise) =>
      _client.post('exercises', exercise.toInput());

  Future<void> update(Exercise exercise) =>
      _client.patch('exercises/${exercise.id}', exercise.toInput());

  Future<void> delete(String id) => _client.delete('exercises/$id');
}
