import 'package:shared_preferences/shared_preferences.dart';

import '../../sync/changes.dart';

/// Favourite exercises of one account.
class FavouritesStorage {
  const FavouritesStorage(this.userId);

  final String userId;

  String get _key => 'training_favourites_$userId';

  Future<Set<int>> read() async {
    final preferences = await SharedPreferences.getInstance();
    final saved = preferences.getStringList(_key) ?? const [];
    return {for (final id in saved) ?int.tryParse(id)};
  }

  Future<void> write(Set<int> ids) async {
    final preferences = await SharedPreferences.getInstance();
    await preferences.setStringList(_key, [for (final id in ids) '$id']);
    Changes.tell(Setting.favourites);
  }
}
