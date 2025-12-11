import 'package:dartz/dartz.dart';
import 'package:hotel_booking_app/core/errors/failures.dart';
import 'package:hotel_booking_app/domain/entities/hotel_entity.dart';
import 'package:hotel_booking_app/domain/repositories/hotel_repository.dart';

class GetHotelsUseCase {
  final HotelRepository repository;

  GetHotelsUseCase(this.repository);

  Future<Either<Failure, List<HotelEntity>>> call() async {
    return await repository.getHotels();
  }
}
