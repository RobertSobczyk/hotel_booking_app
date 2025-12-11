import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/hotel_entity.dart';
import 'image_model.dart';
import 'rating_info_model.dart';

part 'hotel_model.freezed.dart';
part 'hotel_model.g.dart';

/// Hotel data model with JSON serialization - based on actual API response
@freezed
abstract class HotelModel with _$HotelModel {
  const HotelModel._();
  
  const factory HotelModel({
    @JsonKey(name: 'hotel-id') required String hotelId,
    required String name,
    required String destination,
    required int category,
    required double latitude,
    required double longitude,
    required List<ImageModel> images,
    @JsonKey(name: 'rating-info') required RatingInfoModel ratingInfo,
  }) = _HotelModel;

  factory HotelModel.fromJson(Map<String, dynamic> json) =>
      _$HotelModelFromJson(json);

  /// Convert to domain entity
  HotelEntity toEntity() {
    return HotelEntity(
      hotelId: hotelId,
      name: name,
      destination: destination,
      category: category,
      latitude: latitude,
      longitude: longitude,
      imageUrls: images.map((img) => img.large).toList(),
      reviewsCount: ratingInfo.reviewsCount,
      score: ratingInfo.score,
      scoreDescription: ratingInfo.scoreDescription,
    );
  }
}
