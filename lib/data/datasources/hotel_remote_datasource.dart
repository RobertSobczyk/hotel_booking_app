import 'package:dio/dio.dart';
import '../../core/errors/exceptions.dart';
import '../models/hotel_model.dart';

/// Remote data source for hotels
class HotelRemoteDataSource {
  final Dio dio;

  HotelRemoteDataSource({required this.dio});

  /// Fetch hotels from API
  Future<List<HotelModel>> fetchHotels() async {
    try {
      final response = await dio.get('/hotels.json');

      if (response.statusCode == 200) {
        // API returns: { "hotels": [...], "filterOptions": [...], "searchCriteria": {...} }
        final Map<String, dynamic> data = response.data as Map<String, dynamic>;
        final List<dynamic> hotels = data['hotels'] as List<dynamic>;
        return hotels
            .map((json) => HotelModel.fromJson(json as Map<String, dynamic>))
            .toList();
      } else {
        throw ServerException(
          message: 'Failed to load hotels',
          statusCode: response.statusCode,
        );
      }
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.receiveTimeout) {
        throw NetworkException(message: 'Connection timeout');
      } else if (e.type == DioExceptionType.connectionError) {
        throw NetworkException(message: 'No internet connection');
      } else {
        throw ServerException(
          message: e.message ?? 'Unknown error',
          statusCode: e.response?.statusCode,
        );
      }
    } catch (e) {
      throw ParsingException(message: 'Failed to parse hotel data: $e');
    }
  }
}
