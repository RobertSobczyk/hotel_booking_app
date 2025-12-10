import 'package:dartz/dartz.dart';
import '../../core/errors/failures.dart';

/// Favorites repository interface
abstract class FavoritesRepository {
  /// Get list of favorite hotel IDs from local storage
  Future<Either<Failure, List<String>>> getFavoriteIds();

  /// Toggle favorite status for a hotel
  Future<Either<Failure, void>> toggleFavorite(String hotelId);

  /// Check if hotel is favorited
  Future<Either<Failure, bool>> isFavorite(String hotelId);
}
