import 'dart:convert';
import 'dart:typed_data';

import '../../api/api_client.dart';
import 'models/meal_guess.dart';

/// The limit of a picture in packages/shared, in bytes before base64.
const photoMaxBytes = 2000000;

/// Pictures of meals: sent, fetched once, and estimated.
class MealPhotos {
  MealPhotos(this._client);

  /// Sending and reading a picture takes longer than a line of text.
  static const _wait = Duration(seconds: 30);

  final ApiClient _client;
  final _seen = <String, Future<Uint8List?>>{};

  /// The same future while the picture stays the same. A failure is forgotten,
  /// so that it is asked again next time.
  Future<Uint8List?> read(String mealId) =>
      _seen[mealId] ??= _fetch(mealId).onError<ApiException>((_, _) {
        _seen.removeWhere((id, _) => id == mealId);
        return null;
      });

  Future<Uint8List?> _fetch(String mealId) async {
    final body = await _client.get('meals/$mealId/photo');
    return body is Map && body['image'] is String
        ? base64Decode(body['image'] as String)
        : null;
  }

  Future<void> save(String mealId, Uint8List bytes) async {
    await _client.put('meals/$mealId/photo', {
      'image': base64Encode(bytes),
    }, timeout: _wait);
    _seen[mealId] = Future.value(bytes);
  }

  Future<void> delete(String mealId) async {
    await _client.delete('meals/$mealId/photo');
    _seen.removeWhere((id, _) => id == mealId);
  }

  Future<List<MealGuess>> estimate(Uint8List bytes) async {
    final body = await _client.post('meal-estimate', {
      'image': base64Encode(bytes),
    }, timeout: _wait);
    if (body case {'items': final List<Object?> items}) {
      return [
        for (final item in items)
          MealGuess.fromJson(item! as Map<String, Object?>),
      ];
    }
    throw const ApiException(ApiError.server);
  }
}
