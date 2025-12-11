import 'package:freezed_annotation/freezed_annotation.dart';

part 'hotel_entity.freezed.dart';

/// Hotel entity - domain model based on actual API response
@freezed
abstract class HotelEntity with _$HotelEntity {
  const factory HotelEntity({
    required String hotelId,
    required String name,
    required String destination,
    required int category,
    required double latitude,
    required double longitude,
    required List<String> imageUrls,
    required int reviewsCount,
    required double score,
    required String scoreDescription,
  }) = _HotelEntity;
}
