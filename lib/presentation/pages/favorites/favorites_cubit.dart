import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hotel_booking_app/domain/usecases/get_favorites_usecase.dart';
import 'package:hotel_booking_app/domain/usecases/toggle_favorite_usecase.dart';
import 'package:hotel_booking_app/presentation/pages/favorites/favorites_state.dart';

class FavoritesCubit extends Cubit<FavoritesState> {
  final GetFavoritesUseCase _getFavoritesUseCase;
  final ToggleFavoriteUseCase _toggleFavoriteUseCase;

  FavoritesCubit(
    this._getFavoritesUseCase,
    this._toggleFavoriteUseCase,
  ) : super(const FavoritesState.initial());

  Future<void> loadFavorites() async {
    emit(const FavoritesState.loading());

    final result = await _getFavoritesUseCase();

    result.fold(
      (failure) => emit(FavoritesState.error(failure)),
      (favoriteIds) => emit(FavoritesState.loaded(favoriteIds)),
    );
  }

  Future<void> toggleFavorite(String hotelId) async {
    final result = await _toggleFavoriteUseCase(hotelId);

    result.fold(
      (failure) => emit(FavoritesState.error(failure)),
      (_) => loadFavorites(),
    );
  }
}
