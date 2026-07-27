import 'package:shared_preferences/shared_preferences.dart';

abstract interface class FavouriteStorage {
  Future<Set<int>> readFavouriteIds();

  Future<void> writeFavouriteIds(Set<int> ids);
}

class SharedPreferencesFavouriteStorage implements FavouriteStorage {
  SharedPreferencesFavouriteStorage({SharedPreferencesAsync? preferences})
    : _preferences = preferences ?? SharedPreferencesAsync();

  static const _favouriteIdsKey = 'favourite_product_ids';

  final SharedPreferencesAsync _preferences;

  @override
  Future<Set<int>> readFavouriteIds() async {
    final values =
        await _preferences.getStringList(_favouriteIdsKey) ?? const <String>[];

    return values.map(int.tryParse).whereType<int>().toSet();
  }

  @override
  Future<void> writeFavouriteIds(Set<int> ids) async {
    final values = ids.toList()..sort();
    await _preferences.setStringList(
      _favouriteIdsKey,
      values.map((id) => id.toString()).toList(growable: false),
    );
  }
}
