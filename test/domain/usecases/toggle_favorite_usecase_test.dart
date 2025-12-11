import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hotel_booking_app/core/errors/failures.dart';
import 'package:hotel_booking_app/domain/repositories/favorites_repository.dart';
import 'package:hotel_booking_app/domain/usecases/toggle_favorite_usecase.dart';
import 'package:mocktail/mocktail.dart';

class MockFavoritesRepository extends Mock implements FavoritesRepository {}

void main() {
  late ToggleFavoriteUseCase useCase;
  late MockFavoritesRepository mockRepository;

  setUp(() {
    mockRepository = MockFavoritesRepository();
    useCase = ToggleFavoriteUseCase(mockRepository);
  });

  group('ToggleFavoriteUseCase', () {
    const tHotelId = 'hotel123';

    test('should toggle favorite in repository', () async {
      // arrange
      when(() => mockRepository.toggleFavorite(any()))
          .thenAnswer((_) async => const Right(null));

      // act
      final result = await useCase(tHotelId);

      // assert
      expect(result, const Right(null));
      verify(() => mockRepository.toggleFavorite(tHotelId)).called(1);
      verifyNoMoreInteractions(mockRepository);
    });

    test('should return CacheFailure when repository fails', () async {
      // arrange
      const tFailure = CacheFailure(message: 'Failed to toggle favorite');
      when(() => mockRepository.toggleFavorite(any()))
          .thenAnswer((_) async => const Left(tFailure));

      // act
      final result = await useCase(tHotelId);

      // assert
      expect(result, const Left(tFailure));
      verify(() => mockRepository.toggleFavorite(tHotelId)).called(1);
      verifyNoMoreInteractions(mockRepository);
    });
  });
}
