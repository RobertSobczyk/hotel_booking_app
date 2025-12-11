import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/hotel_entity.dart';

part 'hotel_model.freezed.dart';
part 'hotel_model.g.dart';

/// Image model from API
@freezed
class ImageModel with _$ImageModel {
  const factory ImageModel({
    required String large,
    required String small,
  }) = _ImageModel;

  factory ImageModel.fromJson(Map<String, dynamic> json) =>
      _$ImageModelFromJson(json);

  @override
  // TODO: implement large
  String get large => throw UnimplementedError();

  @override
  // TODO: implement small
  String get small => throw UnimplementedError();

  @override
  Map<String, dynamic> toJson() {
    // TODO: implement toJson
    throw UnimplementedError();
  }
}

/// Rating info model from API
@freezed
class RatingInfoModel with _$RatingInfoModel {
  const factory RatingInfoModel({
    @JsonKey(name: 'reviews-count') required int reviewsCount,
    required double score,
    @JsonKey(name: 'score-description') required String scoreDescription,
  }) = _RatingInfoModel;

  factory RatingInfoModel.fromJson(Map<String, dynamic> json) =>
      _$RatingInfoModelFromJson(json);

  @override
  // TODO: implement reviewsCount
  int get reviewsCount => throw UnimplementedError();

  @override
  // TODO: implement score
  double get score => throw UnimplementedError();

  @override
  // TODO: implement scoreDescription
  String get scoreDescription => throw UnimplementedError();

  @override
  Map<String, dynamic> toJson() {
    // TODO: implement toJson
    throw UnimplementedError();
  }
}

/// Hotel data model with JSON serialization - based on actual API response
@freezed
class HotelModel with _$HotelModel {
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

  @override
  // TODO: implement category
  int get category => throw UnimplementedError();

  @override
  // TODO: implement destination
  String get destination => throw UnimplementedError();

  @override
  // TODO: implement hotelId
  String get hotelId => throw UnimplementedError();

  @override
  // TODO: implement images
  List<ImageModel> get images => throw UnimplementedError();

  @override
  // TODO: implement latitude
  double get latitude => throw UnimplementedError();

  @override
  // TODO: implement longitude
  double get longitude => throw UnimplementedError();

  @override
  // TODO: implement name
  String get name => throw UnimplementedError();

  @override
  // TODO: implement ratingInfo
  RatingInfoModel get ratingInfo => throw UnimplementedError();

  @override
  Map<String, dynamic> toJson() {
    // TODO: implement toJson
    throw UnimplementedError();
  }
}
