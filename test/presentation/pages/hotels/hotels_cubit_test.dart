import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hotel_booking_app/core/errors/failures.dart';
import 'package:hotel_booking_app/domain/entities/hotel_entity.dart';
import 'package:hotel_booking_app/domain/usecases/get_hotels_usecase.dart';
import 'package:hotel_booking_app/presentation/pages/hotels/hotels_cubit.dart';
import 'package:hotel_booking_app/presentation/pages/hotels/hotels_state.dart';
import 'package:mocktail/mocktail.dart';

class MockGetHotelsUseCase extends Mock implements GetHotelsUseCase {}

void main() {
  late HotelsCubit cubit;
  late MockGetHotelsUseCase mockGetHotelsUseCase;

  setUp(() {
    mockGetHotelsUseCase = MockGetHotelsUseCase();
    cubit = HotelsCubit(mockGetHotelsUseCase);
  });

  tearDown(() {
    cubit.close();
  });

  group('HotelsCubit', () {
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

    test('initial state should be HotelsInitial', () {
      expect(cubit.state, const HotelsState.initial());
    });

    blocTest<HotelsCubit, HotelsState>(
      'emits [loading, loaded] when loadHotels succeeds',
      build: () {
        when(() => mockGetHotelsUseCase())
            .thenAnswer((_) async => Right(tHotels));
        return cubit;
      },
      act: (cubit) => cubit.loadHotels(),
      expect: () => [
        const HotelsState.loading(),
        HotelsState.loaded(tHotels),
      ],
      verify: (_) {
        verify(() => mockGetHotelsUseCase()).called(1);
      },
    );

    blocTest<HotelsCubit, HotelsState>(
      'emits [loading, error] when loadHotels fails',
      build: () {
        const tFailure = ServerFailure(message: 'Server error');
        when(() => mockGetHotelsUseCase())
            .thenAnswer((_) async => const Left(tFailure));
        return cubit;
      },
      act: (cubit) => cubit.loadHotels(),
      expect: () => [
        const HotelsState.loading(),
        const HotelsState.error(ServerFailure(message: 'Server error')),
      ],
      verify: (_) {
        verify(() => mockGetHotelsUseCase()).called(1);
      },
    );
  });
}
