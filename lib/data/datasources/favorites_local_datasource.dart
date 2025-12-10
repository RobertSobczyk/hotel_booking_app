import 'package:shared_preferences/shared_preferences.dart';
import '../../core/constants/app_constants.dart';
import '../../core/errors/exceptions.dart';

/// Local data source for favorites
class FavoritesLocalDataSource {
  final SharedPreferences sharedPreferences;

  FavoritesLocalDataSource({required this.sharedPreferences});

  /// Get favorite hotel IDs
  Future<List<String>> getFavoriteIds() async {
    try {
      return sharedPreferences.getStringList(AppConstants.favoritesKey) ?? [];
    } catch (e) {
      throw CacheException(message: 'Failed to load favorites: $e');
    }
  }

  /// Save favorite hotel IDs
  Future<void> saveFavoriteIds(List<String> ids) async {
    try {
      await sharedPreferences.setStringList(AppConstants.favoritesKey, ids);
    } catch (e) {
      throw CacheException(message: 'Failed to save favorites: $e');
    }
  }

  /// Toggle favorite status for a hotel
  Future<void> toggleFavorite(String hotelId) async {
    try {
      final favorites = await getFavoriteIds();
      
      if (favorites.contains(hotelId)) {
        favorites.remove(hotelId);
      } else {
        favorites.add(hotelId);
      }
      
      await saveFavoriteIds(favorites);
    } catch (e) {
      throw CacheException(message: 'Failed to toggle favorite: $e');
    }
  }

  /// Check if hotel is favorited
  Future<bool> isFavorite(String hotelId) async {
    try {
      final favorites = await getFavoriteIds();
      return favorites.contains(hotelId);
    } catch (e) {
      throw CacheException(message: 'Failed to check favorite status: $e');
    }
  }
}
