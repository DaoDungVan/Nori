import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Keeps the sign-in token in the system keystore, never in plain preferences.
class SessionStorage {
  const SessionStorage([this._store = const FlutterSecureStorage()]);

  static const _key = 'session_token';

  final FlutterSecureStorage _store;

  /// Null when signed out, or when the stored value can no longer be read
  /// (for example after a restore onto another device).
  Future<String?> read() async {
    try {
      return await _store.read(key: _key);
    } on PlatformException {
      await clear();
      return null;
    }
  }

  Future<void> save(String token) => _store.write(key: _key, value: token);

  Future<void> clear() => _store.delete(key: _key);
}
