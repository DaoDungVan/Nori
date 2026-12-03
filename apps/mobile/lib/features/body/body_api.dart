import '../../api/api_client.dart';
import 'models/body_profile.dart';

class BodyApi {
  const BodyApi(this._client);

  final ApiClient _client;

  /// Null when the user has not entered anything yet.
  Future<BodyProfile?> profile() async {
    final body = await _client.get('body-profile');
    return body == null ? null : _read(body);
  }

  Future<BodyProfile> save(BodyInput input) async =>
      _read(await _client.put('body-profile', input.toJson()));

  Future<void> delete() => _client.delete('body-profile');

  BodyProfile _read(Object? body) {
    if (body case final Map<String, Object?> json) {
      return BodyProfile.fromJson(json);
    }
    throw const ApiException(ApiError.server);
  }

  /// Null when the model cannot place what was typed.
  Future<ActivityLevel?> guessLevel(String text, int birthYear) async {
    final body = await _client.post('activity-level', {
      'text': text,
      'birthYear': birthYear,
    });
    final wire = (body! as Map<String, Object?>)['level'];
    return ActivityLevel.values
        .where((level) => level.wire == wire)
        .firstOrNull;
  }
}
