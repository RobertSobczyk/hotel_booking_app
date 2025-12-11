import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooked_bloc/hooked_bloc.dart';
import 'package:hotel_booking_app/core/constants/app_colors.dart';
import 'package:hotel_booking_app/domain/entities/hotel_entity.dart';
import 'package:hotel_booking_app/domain/usecases/get_favorites_usecase.dart';
import 'package:hotel_booking_app/domain/usecases/get_hotels_usecase.dart';
import 'package:hotel_booking_app/domain/usecases/toggle_favorite_usecase.dart';
import 'package:hotel_booking_app/presentation/pages/favorites/favorites_cubit.dart';
import 'package:hotel_booking_app/presentation/pages/favorites/favorites_state.dart';
import 'package:hotel_booking_app/presentation/pages/hotels/hotels_page.dart';

class FavoritesPage extends HookWidget {
  final GetHotelsUseCase getHotelsUseCase;
  final GetFavoritesUseCase getFavoritesUseCase;
  final ToggleFavoriteUseCase toggleFavoriteUseCase;

  const FavoritesPage({
    required this.getHotelsUseCase,
    required this.getFavoritesUseCase,
    required this.toggleFavoriteUseCase,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => FavoritesCubit(
        getFavoritesUseCase,
        toggleFavoriteUseCase,
      )..loadFavorites(),
      child: FavoritesView(
        getHotelsUseCase: getHotelsUseCase,
        toggleFavoriteUseCase: toggleFavoriteUseCase,
      ),
    );
  }
}

class FavoritesView extends HookWidget {
  final GetHotelsUseCase getHotelsUseCase;
  final ToggleFavoriteUseCase toggleFavoriteUseCase;

  const FavoritesView({
    required this.getHotelsUseCase,
    required this.toggleFavoriteUseCase,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final cubit = useBloc<FavoritesCubit>();
    final state = useBlocBuilder(cubit);
    final allHotels = useState<List<HotelEntity>>([]);
    final isLoadingHotels = useState(true);

    useEffect(() {
      var disposed = false;
      getHotelsUseCase().then((result) {
        if (disposed) return;
        result.fold(
          (_) => isLoadingHotels.value = false,
          (hotels) {
            allHotels.value = hotels;
            isLoadingHotels.value = false;
          },
        );
      });
      return () => disposed = true;
    }, []);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.backgroundBrand,
        title: const Text(
          'Favoriten',
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
      ),
      body: state.map(
        initial: (_) => const Center(
          child: CircularProgressIndicator(),
        ),
        loading: (_) => const Center(
          child: CircularProgressIndicator(),
        ),
        loaded: (state) {
          if (isLoadingHotels.value) {
            return const Center(child: CircularProgressIndicator());
          }

          final favoriteHotels = allHotels.value
              .where((hotel) => state.favoriteIds.contains(hotel.hotelId))
              .toList();

          if (favoriteHotels.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.favorite_border,
                    size: 64,
                    color: Colors.grey[400],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Keine Favoriten',
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.grey[600],
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Fügen Sie Hotels zu Ihren Favoriten hinzu',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[500],
                    ),
                  ),
                ],
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: favoriteHotels.length,
            itemBuilder: (context, index) {
              final hotel = favoriteHotels[index];
              return HotelCard(
                hotel: hotel,
                isFavorite: true,
                onFavoriteToggle: () async {
                  await toggleFavoriteUseCase(hotel.hotelId);
                  cubit.loadFavorites();
                },
              );
            },
          );
        },
        error: (state) => Center(
          child: Text('Fehler: ${state.failure.message}'),
        ),
      ),
    );
  }
}
