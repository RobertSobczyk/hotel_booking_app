/// App-wide constants
class AppConstants {
  AppConstants._();

  // API
  static const String baseUrl = 'http://d3ttsq6u5udup6.cloudfront.net';
  static const String hotelsEndpoint = '/hotels.json';

  // SharedPreferences Keys
  static const String favoritesKey = 'favorite_hotel_ids';

  // Timeouts
  static const Duration networkTimeout = Duration(seconds: 30);
  static const Duration cacheValidDuration = Duration(hours: 1);

  // Pagination (if needed in future)
  static const int defaultPageSize = 20;

  // Error Messages
  static const String networkErrorMessage =
      'Bitte überprüfe deine Internetverbindung';
  static const String genericErrorMessage = 'Ein Fehler ist aufgetreten';
  static const String noFavoritesMessage = 'Keine Favoriten vorhanden';
}
