import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hotel_booking_app/core/constants/app_colors.dart';
import 'package:hotel_booking_app/core/constants/app_dimens.dart';
import 'package:hotel_booking_app/core/network/network_client.dart';
import 'package:hotel_booking_app/data/datasources/favorites_local_datasource.dart';
import 'package:hotel_booking_app/data/datasources/hotel_remote_datasource.dart';
import 'package:hotel_booking_app/data/repositories/favorites_repository_impl.dart';
import 'package:hotel_booking_app/data/repositories/hotel_repository_impl.dart';
import 'package:hotel_booking_app/domain/usecases/get_favorites_usecase.dart';
import 'package:hotel_booking_app/domain/usecases/get_hotels_usecase.dart';
import 'package:hotel_booking_app/domain/usecases/toggle_favorite_usecase.dart';
import 'package:hotel_booking_app/presentation/pages/account/account_page.dart';
import 'package:hotel_booking_app/presentation/pages/favorites/favorites_page.dart';
import 'package:hotel_booking_app/presentation/pages/hotels/hotels_page.dart';
import 'package:hotel_booking_app/presentation/pages/overview/overview_page.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize SharedPreferences
  final sharedPreferences = await SharedPreferences.getInstance();

  // Create Dio instance
  final dio = NetworkClient.createDio();

  // Initialize datasources
  final hotelRemoteDataSource = HotelRemoteDataSource(dio: dio);
  final favoritesLocalDataSource =
      FavoritesLocalDataSource(sharedPreferences: sharedPreferences);

  // Initialize repositories
  final hotelRepository =
      HotelRepositoryImpl(remoteDataSource: hotelRemoteDataSource);
  final favoritesRepository =
      FavoritesRepositoryImpl(localDataSource: favoritesLocalDataSource);

  // Initialize use cases
  final getHotelsUseCase = GetHotelsUseCase(hotelRepository);
  final getFavoritesUseCase = GetFavoritesUseCase(favoritesRepository);
  final toggleFavoriteUseCase = ToggleFavoriteUseCase(favoritesRepository);

  runApp(
    MyApp(
      getHotelsUseCase: getHotelsUseCase,
      getFavoritesUseCase: getFavoritesUseCase,
      toggleFavoriteUseCase: toggleFavoriteUseCase,
    ),
  );
}

class MyApp extends StatelessWidget {
  final GetHotelsUseCase getHotelsUseCase;
  final GetFavoritesUseCase getFavoritesUseCase;
  final ToggleFavoriteUseCase toggleFavoriteUseCase;

  const MyApp({
    required this.getHotelsUseCase,
    required this.getFavoritesUseCase,
    required this.toggleFavoriteUseCase,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Hotel Booking',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Open Sans',
      ),
      home: MainPage(
        getHotelsUseCase: getHotelsUseCase,
        getFavoritesUseCase: getFavoritesUseCase,
        toggleFavoriteUseCase: toggleFavoriteUseCase,
      ),
    );
  }
}

class MainPage extends HookWidget {
  final GetHotelsUseCase getHotelsUseCase;
  final GetFavoritesUseCase getFavoritesUseCase;
  final ToggleFavoriteUseCase toggleFavoriteUseCase;

  const MainPage({
    required this.getHotelsUseCase,
    required this.getFavoritesUseCase,
    required this.toggleFavoriteUseCase,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final selectedIndex = useState(1); // Start with Hotels tab

    final pages = [
      const OverviewPage(),
      HotelsPage(
        getHotelsUseCase: getHotelsUseCase,
        getFavoritesUseCase: getFavoritesUseCase,
        toggleFavoriteUseCase: toggleFavoriteUseCase,
      ),
      FavoritesPage(
        getHotelsUseCase: getHotelsUseCase,
        getFavoritesUseCase: getFavoritesUseCase,
        toggleFavoriteUseCase: toggleFavoriteUseCase,
      ),
      const AccountPage(),
    ];

    return Scaffold(
      body: pages[selectedIndex.value],
      bottomNavigationBar: Container(
        height: AppDimens.bottomNavHeight,
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.08),
              blurRadius: 8,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: BottomNavigationBar(
          currentIndex: selectedIndex.value,
          onTap: (index) => selectedIndex.value = index,
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.white,
          selectedItemColor: AppColors.primary,
          unselectedItemColor: AppColors.iconInactive,
          selectedFontSize: 12,
          unselectedFontSize: 12,
          iconSize: 24,
          elevation: 0,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.dashboard_outlined),
              activeIcon: Icon(Icons.dashboard),
              label: 'Übersicht',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.hotel_outlined),
              activeIcon: Icon(Icons.hotel),
              label: 'Hotels',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.favorite_border),
              activeIcon: Icon(Icons.favorite),
              label: 'Favoriten',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_outline),
              activeIcon: Icon(Icons.person),
              label: 'Konto',
            ),
          ],
        ),
      ),
    );
  }
}
