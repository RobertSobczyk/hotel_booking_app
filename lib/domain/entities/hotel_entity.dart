import 'package:freezed_annotation/freezed_annotation.dart';

part 'hotel_entity.freezed.dart';

/// Hotel entity - domain model based on actual API response
@freezed
class HotelEntity with _$HotelEntity {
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
  // TODO: implement imageUrls
  List<String> get imageUrls => throw UnimplementedError();
  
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
  // TODO: implement reviewsCount
  int get reviewsCount => throw UnimplementedError();
  
  @override
  // TODO: implement score
  double get score => throw UnimplementedError();
  
  @override
  // TODO: implement scoreDescription
  String get scoreDescription => throw UnimplementedError();
}
