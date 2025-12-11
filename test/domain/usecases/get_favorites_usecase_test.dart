import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hotel_booking_app/core/errors/failures.dart';
import 'package:hotel_booking_app/domain/repositories/favorites_repository.dart';
import 'package:hotel_booking_app/domain/usecases/get_favorites_usecase.dart';
import 'package:mocktail/mocktail.dart';

class MockFavoritesRepository extends Mock implements FavoritesRepository {}

void main() {
  late GetFavoritesUseCase useCase;
  late MockFavoritesRepository mockRepository;

  setUp(() {
    mockRepository = MockFavoritesRepository();
    useCase = GetFavoritesUseCase(mockRepository);
  });

  group('GetFavoritesUseCase', () {
    final tFavoriteIds = ['1', '2', '3'];

    test('should get favorite IDs from repository', () async {
      // arrange
      when(() => mockRepository.getFavoriteIds())
          .thenAnswer((_) async => Right(tFavoriteIds));

      // act
      final result = await useCase();

      // assert
      expect(result, Right(tFavoriteIds));
      verify(() => mockRepository.getFavoriteIds()).called(1);
      verifyNoMoreInteractions(mockRepository);
    });

    test('should return CacheFailure when repository fails', () async {
      // arrange
      const tFailure = CacheFailure(message: 'Cache error');
      when(() => mockRepository.getFavoriteIds())
          .thenAnswer((_) async => const Left(tFailure));

      // act
      final result = await useCase();

      // assert
      expect(result, const Left(tFailure));
      verify(() => mockRepository.getFavoriteIds()).called(1);
      verifyNoMoreInteractions(mockRepository);
    });
  });
}
