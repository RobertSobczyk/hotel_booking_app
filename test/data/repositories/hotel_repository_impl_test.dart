import 'package:flutter_test/flutter_test.dart';
import 'package:hotel_booking_app/core/errors/exceptions.dart';
import 'package:hotel_booking_app/core/errors/failures.dart';
import 'package:hotel_booking_app/data/datasources/hotel_remote_datasource.dart';
import 'package:hotel_booking_app/data/models/hotel_model.dart';
import 'package:hotel_booking_app/data/models/image_model.dart';
import 'package:hotel_booking_app/data/models/rating_info_model.dart';
import 'package:hotel_booking_app/data/repositories/hotel_repository_impl.dart';
import 'package:hotel_booking_app/domain/entities/hotel_entity.dart';
import 'package:mocktail/mocktail.dart';

class MockHotelRemoteDataSource extends Mock implements HotelRemoteDataSource {}

void main() {
  late HotelRepositoryImpl repository;
  late MockHotelRemoteDataSource mockRemoteDataSource;

  setUp(() {
    mockRemoteDataSource = MockHotelRemoteDataSource();
    repository = HotelRepositoryImpl(remoteDataSource: mockRemoteDataSource);
  });

  group('HotelRepositoryImpl', () {
    final tHotelModels = [
      const HotelModel(
        hotelId: '1',
        name: 'Test Hotel',
        destination: 'Test City',
        category: 4,
        latitude: 0.0,
        longitude: 0.0,
        images: [
          ImageModel(
            small: 'small.jpg',
            large: 'large.jpg',
          ),
        ],
        ratingInfo: RatingInfoModel(
          reviewsCount: 100,
          score: 8.5,
          scoreDescription: 'Very Good',
        ),
      ),
    ];

    final tHotelEntities = tHotelModels.map((m) => m.toEntity()).toList();

    test('should return hotel entities when remote data source succeeds',
        () async {
      // arrange
      when(() => mockRemoteDataSource.fetchHotels())
          .thenAnswer((_) async => tHotelModels);

      // act
      final result = await repository.getHotels();

      // assert
      result.fold(
        (failure) => fail('Should return success'),
        (entities) => expect(entities, tHotelEntities),
      );
      verify(() => mockRemoteDataSource.fetchHotels()).called(1);
    });

    test('should return NetworkFailure when NetworkException is thrown',
        () async {
      // arrange
      when(() => mockRemoteDataSource.fetchHotels())
          .thenThrow(const NetworkException(message: 'No internet'));

      // act
      final result = await repository.getHotels();

      // assert
      result.fold(
        (failure) {
          expect(failure, isA<NetworkFailure>());
          expect(failure.message, 'No internet');
        },
        (_) => fail('Should return failure'),
      );
      verify(() => mockRemoteDataSource.fetchHotels()).called(1);
    });

    test('should return ServerFailure when ServerException is thrown',
        () async {
      // arrange
      when(() => mockRemoteDataSource.fetchHotels()).thenThrow(
        const ServerException(message: 'Server error', statusCode: 500),
      );

      // act
      final result = await repository.getHotels();

      // assert
      result.fold(
        (failure) {
          expect(failure, isA<ServerFailure>());
          expect(failure.message, 'Server error');
          expect((failure as ServerFailure).statusCode, 500);
        },
        (_) => fail('Should return failure'),
      );
      verify(() => mockRemoteDataSource.fetchHotels()).called(1);
    });

    test('should return ParsingFailure when ParsingException is thrown',
        () async {
      // arrange
      when(() => mockRemoteDataSource.fetchHotels())
          .thenThrow(const ParsingException(message: 'Invalid JSON'));

      // act
      final result = await repository.getHotels();

      // assert
      result.fold(
        (failure) {
          expect(failure, isA<ParsingFailure>());
          expect(failure.message, 'Invalid JSON');
        },
        (_) => fail('Should return failure'),
      );
      verify(() => mockRemoteDataSource.fetchHotels()).called(1);
    });

    test('should return ServerFailure when unexpected error occurs', () async {
      // arrange
      when(() => mockRemoteDataSource.fetchHotels())
          .thenThrow(Exception('Unexpected'));

      // act
      final result = await repository.getHotels();

      // assert
      expect(result.isLeft(), true);
      result.fold(
        (failure) {
          expect(failure, isA<ServerFailure>());
          expect(
              (failure as ServerFailure).message.contains('Unexpected'), true);
        },
        (_) => fail('Should return Left'),
      );
      verify(() => mockRemoteDataSource.fetchHotels()).called(1);
    });
  });
}
