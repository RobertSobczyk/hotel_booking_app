import 'package:dartz/dartz.dart';
import 'package:hotel_booking_app/core/errors/failures.dart';
import 'package:hotel_booking_app/domain/repositories/favorites_repository.dart';

class ToggleFavoriteUseCase {
  final FavoritesRepository repository;

  ToggleFavoriteUseCase(this.repository);

  Future<Either<Failure, void>> call(String hotelId) async {
    return await repository.toggleFavorite(hotelId);
  }
}
