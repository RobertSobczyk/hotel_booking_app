import 'package:flutter_test/flutter_test.dart';
import 'package:hotel_booking_app/core/errors/exceptions.dart';
import 'package:hotel_booking_app/data/datasources/favorites_local_datasource.dart';
import 'package:hotel_booking_app/data/repositories/favorites_repository_impl.dart';
import 'package:mocktail/mocktail.dart';

class MockFavoritesLocalDataSource extends Mock
    implements FavoritesLocalDataSource {}

void main() {
  late FavoritesRepositoryImpl repository;
  late MockFavoritesLocalDataSource mockLocalDataSource;

  setUp(() {
    mockLocalDataSource = MockFavoritesLocalDataSource();
    repository =
        FavoritesRepositoryImpl(localDataSource: mockLocalDataSource);
  });

  group('FavoritesRepositoryImpl', () {
    final tFavoriteIds = ['1', '2', '3'];

    group('getFavoriteIds', () {
      test('should return favorite IDs when local data source succeeds',
          () async {
        // arrange
        when(() => mockLocalDataSource.getFavoriteIds())
            .thenAnswer((_) async => tFavoriteIds);

        // act
        final result = await repository.getFavoriteIds();

        // assert
        expect(result.isRight(), true);
        result.fold(
          (_) => fail('Should return Right'),
          (ids) => expect(ids, tFavoriteIds),
        );
        verify(() => mockLocalDataSource.getFavoriteIds()).called(1);
      });

      test('should return CacheFailure when CacheException is thrown',
          () async {
        // arrange
        when(() => mockLocalDataSource.getFavoriteIds())
            .thenThrow(const CacheException(message: 'Cache error'));

        // act
        final result = await repository.getFavoriteIds();

        // assert
        expect(result.isLeft(), true);
        result.fold(
          (failure) => expect(failure.message, 'Cache error'),
          (_) => fail('Should return Left'),
        );
        verify(() => mockLocalDataSource.getFavoriteIds()).called(1);
      });

      test('should return CacheFailure when unexpected error occurs',
          () async {
        // arrange
        when(() => mockLocalDataSource.getFavoriteIds())
            .thenThrow(Exception('Unexpected'));

        // act
        final result = await repository.getFavoriteIds();

        // assert
        expect(result.isLeft(), true);
        result.fold(
          (failure) => expect(failure.message.contains('Unexpected'), true),
          (_) => fail('Should return Left'),
        );
        verify(() => mockLocalDataSource.getFavoriteIds()).called(1);
      });
    });

    group('toggleFavorite', () {
      const tHotelId = 'hotel123';

      test('should return Right when toggle succeeds', () async {
        // arrange
        when(() => mockLocalDataSource.toggleFavorite(any()))
            .thenAnswer((_) async => {});

        // act
        final result = await repository.toggleFavorite(tHotelId);

        // assert
        expect(result.isRight(), true);
        verify(() => mockLocalDataSource.toggleFavorite(tHotelId)).called(1);
      });

      test('should return CacheFailure when CacheException is thrown',
          () async {
        // arrange
        when(() => mockLocalDataSource.toggleFavorite(any()))
            .thenThrow(const CacheException(message: 'Failed to toggle'));

        // act
        final result = await repository.toggleFavorite(tHotelId);

        // assert
        expect(result.isLeft(), true);
        result.fold(
          (failure) => expect(failure.message, 'Failed to toggle'),
          (_) => fail('Should return Left'),
        );
        verify(() => mockLocalDataSource.toggleFavorite(tHotelId)).called(1);
      });
    });

    group('isFavorite', () {
      const tHotelId = 'hotel123';

      test('should return true when hotel is favorited', () async {
        // arrange
        when(() => mockLocalDataSource.isFavorite(any()))
            .thenAnswer((_) async => true);

        // act
        final result = await repository.isFavorite(tHotelId);

        // assert
        expect(result.isRight(), true);
        result.fold(
          (_) => fail('Should return Right'),
          (isFav) => expect(isFav, true),
        );
        verify(() => mockLocalDataSource.isFavorite(tHotelId)).called(1);
      });

      test('should return false when hotel is not favorited', () async {
        // arrange
        when(() => mockLocalDataSource.isFavorite(any()))
            .thenAnswer((_) async => false);

        // act
        final result = await repository.isFavorite(tHotelId);

        // assert
        expect(result.isRight(), true);
        result.fold(
          (_) => fail('Should return Right'),
          (isFav) => expect(isFav, false),
        );
        verify(() => mockLocalDataSource.isFavorite(tHotelId)).called(1);
      });

      test('should return CacheFailure when CacheException is thrown',
          () async {
        // arrange
        when(() => mockLocalDataSource.isFavorite(any()))
            .thenThrow(const CacheException(message: 'Cache error'));

        // act
        final result = await repository.isFavorite(tHotelId);

        // assert
        expect(result.isLeft(), true);
        result.fold(
          (failure) => expect(failure.message, 'Cache error'),
          (_) => fail('Should return Left'),
        );
        verify(() => mockLocalDataSource.isFavorite(tHotelId)).called(1);
      });
    });
  });
}
