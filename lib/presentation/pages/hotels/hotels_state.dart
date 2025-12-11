import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hotel_booking_app/core/errors/failures.dart';
import 'package:hotel_booking_app/domain/entities/hotel_entity.dart';

part 'hotels_state.freezed.dart';

@freezed
class HotelsState with _$HotelsState {
  const factory HotelsState.initial() = HotelsInitial;
  const factory HotelsState.loading() = HotelsLoading;
  const factory HotelsState.loaded(List<HotelEntity> hotels) = HotelsLoaded;
  const factory HotelsState.error(Failure failure) = HotelsError;
}
