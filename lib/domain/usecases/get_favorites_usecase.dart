import 'package:dartz/dartz.dart';
import 'package:hotel_booking_app/core/errors/failures.dart';
import 'package:hotel_booking_app/domain/repositories/favorites_repository.dart';

class GetFavoritesUseCase {
  final FavoritesRepository repository;

  GetFavoritesUseCase(this.repository);

  Future<Either<Failure, List<String>>> call() async {
    return await repository.getFavoriteIds();
  }
}
