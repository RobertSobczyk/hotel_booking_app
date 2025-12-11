import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooked_bloc/hooked_bloc.dart';
import 'package:hotel_booking_app/core/constants/app_colors.dart';
import 'package:hotel_booking_app/domain/entities/hotel_entity.dart';
import 'package:hotel_booking_app/domain/usecases/get_favorites_usecase.dart';
import 'package:hotel_booking_app/domain/usecases/get_hotels_usecase.dart';
import 'package:hotel_booking_app/domain/usecases/toggle_favorite_usecase.dart';
import 'package:hotel_booking_app/presentation/pages/hotels/hotels_cubit.dart';
import 'package:hotel_booking_app/presentation/pages/hotels/hotels_state.dart';

class HotelsPage extends HookWidget {
  final GetHotelsUseCase getHotelsUseCase;
  final GetFavoritesUseCase getFavoritesUseCase;
  final ToggleFavoriteUseCase toggleFavoriteUseCase;

  const HotelsPage({
    required this.getHotelsUseCase,
    required this.getFavoritesUseCase,
    required this.toggleFavoriteUseCase,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => HotelsCubit(getHotelsUseCase)..loadHotels(),
      child: HotelsView(
        getFavoritesUseCase: getFavoritesUseCase,
        toggleFavoriteUseCase: toggleFavoriteUseCase,
      ),
    );
  }
}

class HotelsView extends HookWidget {
  final GetFavoritesUseCase getFavoritesUseCase;
  final ToggleFavoriteUseCase toggleFavoriteUseCase;

  const HotelsView({
    required this.getFavoritesUseCase,
    required this.toggleFavoriteUseCase,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final cubit = useBloc<HotelsCubit>();
    final state = useBlocBuilder(cubit);
    final favorites = useState<Set<String>>({});

    useEffect(() {
      var disposed = false;
      getFavoritesUseCase().then((result) {
        if (disposed) return;
        result.fold(
          (_) {},
          (ids) => favorites.value = ids.toSet(),
        );
      });
      return () => disposed = true;
    }, []);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.backgroundBrand,
        title: const Text(
          'Hotels',
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
      ),
      body: state.map(
        initial: (_) => const Center(
          child: Text('Warte auf Laden...'),
        ),
        loading: (_) => const Center(
          child: CircularProgressIndicator(),
        ),
        loaded: (state) => ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: state.hotels.length,
          itemBuilder: (context, index) {
            final hotel = state.hotels[index];
            return HotelCard(
              hotel: hotel,
              isFavorite: favorites.value.contains(hotel.hotelId),
              onFavoriteToggle: () async {
                final result = await toggleFavoriteUseCase(hotel.hotelId);
                result.fold(
                  (_) {},
                  (_) {
                    final newFavorites = Set<String>.from(favorites.value);
                    if (newFavorites.contains(hotel.hotelId)) {
                      newFavorites.remove(hotel.hotelId);
                    } else {
                      newFavorites.add(hotel.hotelId);
                    }
                    favorites.value = newFavorites;
                  },
                );
              },
            );
          },
        ),
        error: (state) => Center(
          child: Text('Fehler: ${state.failure.message}'),
        ),
      ),
    );
  }
}

class HotelCard extends StatelessWidget {
  final HotelEntity hotel;
  final bool isFavorite;
  final VoidCallback onFavoriteToggle;

  const HotelCard({
    required this.hotel,
    required this.isFavorite,
    required this.onFavoriteToggle,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 3,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Hotel Image
          Stack(
            children: [
              AspectRatio(
                aspectRatio: 16 / 9,
                child: hotel.imageUrls.isNotEmpty
                    ? Image.network(
                        hotel.imageUrls.first,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            color: Colors.grey[300],
                            child: const Icon(Icons.hotel, size: 64, color: Colors.grey),
                          );
                        },
                      )
                    : Container(
                        color: Colors.grey[300],
                        child: const Icon(Icons.hotel, size: 64, color: Colors.grey),
                      ),
              ),
              // Favorite button - top right
              Positioned(
                top: 8,
                right: 8,
                child: Material(
                  color: Colors.white,
                  shape: const CircleBorder(),
                  elevation: 2,
                  child: InkWell(
                    customBorder: const CircleBorder(),
                    onTap: onFavoriteToggle,
                    child: Padding(
                      padding: const EdgeInsets.all(8),
                      child: Icon(
                        isFavorite ? Icons.favorite : Icons.favorite_border,
                        color: isFavorite ? Colors.red : Colors.grey[700],
                        size: 24,
                      ),
                    ),
                  ),
                ),
              ),
              // Category badge (Stars) - overlay on image
              Positioned(
                left: 12,
                bottom: 12,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      ...List.generate(
                        hotel.category,
                        (index) => const Icon(Icons.star, size: 14, color: Colors.amber),
                      ),
                      if (hotel.category < 5)
                        const Icon(Icons.help_outline, size: 14, color: Colors.grey),
                    ],
                  ),
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Hotel Name
                Text(
                  hotel.name,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    height: 1.2,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 6),
                // Destination
                Text(
                  hotel.destination,
                  style: TextStyle(
                    fontSize: 15,
                    color: Colors.grey[700],
                  ),
                ),
                const SizedBox(height: 16),
                // Divider
                Divider(height: 1, color: Colors.grey[300]),
                const SizedBox(height: 16),
                // Details row (8 Tage | 7 Nächte, etc) - placeholder since we don't have this data
                Row(
                  children: [
                    Text(
                      '8 Tage | 7 Nächte',
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.grey[700],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Text(
                      'Doppelzimmer | Frühstück',
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.grey[700],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Text(
                      '2 Erw., 2 Kinder | inkl. Flug',
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.grey[700],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                // Price section
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'ab',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey[600],
                          ),
                        ),
                        Text(
                          '1.279,00 €',
                          style: const TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          '319,75 € p.P.',
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                // CTA Button
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFFF8C00),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: const Text(
                      'Zu den Angeboten',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
