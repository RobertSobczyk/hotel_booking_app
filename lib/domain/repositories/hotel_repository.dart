import 'package:dartz/dartz.dart';
import '../../core/errors/failures.dart';
import '../entities/hotel_entity.dart';

/// Hotel repository interface
abstract class HotelRepository {
  /// Fetch all hotels from remote API
  Future<Either<Failure, List<HotelEntity>>> getHotels();
}
 