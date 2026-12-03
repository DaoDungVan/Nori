import 'dart:convert';
import 'dart:typed_data';

import 'package:shared_preferences/shared_preferences.dart';

import '../../sync/changes.dart';

/// The picture of the person, kept for the account.
class AvatarStorage {
  const AvatarStorage(this.userId);

  final String userId;

  String get _key => 'avatar_$userId';

  Future<Uint8List?> read() async {
    final preferences = await SharedPreferences.getInstance();
    final saved = preferences.getString(_key);
    if (saved == null) return null;
    try {
      return base64Decode(saved);
    } on FormatException {
      return null;
    }
  }

  /// Null removes the picture.
  Future<void> write(Uint8List? bytes) async {
    final preferences = await SharedPreferences.getInstance();
    if (bytes == null) {
      await preferences.remove(_key);
    } else {
      await preferences.setString(_key, base64Encode(bytes));
    }
    Changes.tell(Setting.avatar);
  }
}
