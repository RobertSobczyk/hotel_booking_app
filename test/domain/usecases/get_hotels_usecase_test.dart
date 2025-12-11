import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hotel_booking_app/core/errors/failures.dart';
import 'package:hotel_booking_app/domain/entities/hotel_entity.dart';
import 'package:hotel_booking_app/domain/repositories/hotel_repository.dart';
import 'package:hotel_booking_app/domain/usecases/get_hotels_usecase.dart';
import 'package:mocktail/mocktail.dart';

class MockHotelRepository extends Mock implements HotelRepository {}

void main() {
  late GetHotelsUseCase useCase;
  late MockHotelRepository mockRepository;

  setUp(() {
    mockRepository = MockHotelRepository();
    useCase = GetHotelsUseCase(mockRepository);
  });

  group('GetHotelsUseCase', () {
    final tHotels = [
      const HotelEntity(
        hotelId: '1',
        name: 'Test Hotel',
        destination: 'Test City',
        category: 4,
        latitude: 0.0,
        longitude: 0.0,
        imageUrls: [],
        reviewsCount: 100,
        score: 8.5,
        scoreDescription: 'Very Good',
      ),
    ];

    test('should get hotels from repository', () async {
      // arrange
      when(() => mockRepository.getHotels())
          .thenAnswer((_) async => Right(tHotels));

      // act
      final result = await useCase();

      // assert
      expect(result, Right(tHotels));
      verify(() => mockRepository.getHotels()).called(1);
      verifyNoMoreInteractions(mockRepository);
    });

    test('should return ServerFailure when repository fails', () async {
      // arrange
      const tFailure = ServerFailure(message: 'Server error');
      when(() => mockRepository.getHotels())
          .thenAnswer((_) async => const Left(tFailure));

      // act
      final result = await useCase();

      // assert
      expect(result, const Left(tFailure));
      verify(() => mockRepository.getHotels()).called(1);
      verifyNoMoreInteractions(mockRepository);
    });
  });
}
