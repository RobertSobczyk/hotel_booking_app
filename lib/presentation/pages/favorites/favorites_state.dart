import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hotel_booking_app/core/errors/failures.dart';

part 'favorites_state.freezed.dart';

@freezed
class FavoritesState with _$FavoritesState {
  const factory FavoritesState.initial() = FavoritesInitial;
  const factory FavoritesState.loading() = FavoritesLoading;
  const factory FavoritesState.loaded(List<String> favoriteIds) =
      FavoritesLoaded;
  const factory FavoritesState.error(Failure failure) = FavoritesError;
}
