import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hotel_booking_app/core/errors/failures.dart';
import 'package:hotel_booking_app/domain/usecases/get_favorites_usecase.dart';
import 'package:hotel_booking_app/domain/usecases/toggle_favorite_usecase.dart';
import 'package:hotel_booking_app/presentation/pages/favorites/favorites_cubit.dart';
import 'package:hotel_booking_app/presentation/pages/favorites/favorites_state.dart';
import 'package:mocktail/mocktail.dart';

class MockGetFavoritesUseCase extends Mock implements GetFavoritesUseCase {}
class MockToggleFavoriteUseCase extends Mock implements ToggleFavoriteUseCase {}

void main() {
  late FavoritesCubit cubit;
  late MockGetFavoritesUseCase mockGetFavoritesUseCase;
  late MockToggleFavoriteUseCase mockToggleFavoriteUseCase;

  setUp(() {
    mockGetFavoritesUseCase = MockGetFavoritesUseCase();
    mockToggleFavoriteUseCase = MockToggleFavoriteUseCase();
    cubit = FavoritesCubit(
      mockGetFavoritesUseCase,
      mockToggleFavoriteUseCase,
    );
  });

  tearDown(() {
    cubit.close();
  });

  group('FavoritesCubit', () {
    final tFavoriteIds = ['1', '2', '3'];

    test('initial state should be FavoritesInitial', () {
      expect(cubit.state, const FavoritesState.initial());
    });

    blocTest<FavoritesCubit, FavoritesState>(
      'emits [loading, loaded] when loadFavorites succeeds',
      build: () {
        when(() => mockGetFavoritesUseCase())
            .thenAnswer((_) async => Right(tFavoriteIds));
        return cubit;
      },
      act: (cubit) => cubit.loadFavorites(),
      expect: () => [
        const FavoritesState.loading(),
        FavoritesState.loaded(tFavoriteIds),
      ],
      verify: (_) {
        verify(() => mockGetFavoritesUseCase()).called(1);
      },
    );

    blocTest<FavoritesCubit, FavoritesState>(
      'emits [loading, error] when loadFavorites fails',
      build: () {
        const tFailure = CacheFailure(message: 'Cache error');
        when(() => mockGetFavoritesUseCase())
            .thenAnswer((_) async => const Left(tFailure));
        return cubit;
      },
      act: (cubit) => cubit.loadFavorites(),
      expect: () => [
        const FavoritesState.loading(),
        const FavoritesState.error(CacheFailure(message: 'Cache error')),
      ],
      verify: (_) {
        verify(() => mockGetFavoritesUseCase()).called(1);
      },
    );

    blocTest<FavoritesCubit, FavoritesState>(
      'emits [loading, loaded] when toggleFavorite succeeds',
      build: () {
        when(() => mockToggleFavoriteUseCase(any()))
            .thenAnswer((_) async => const Right(null));
        when(() => mockGetFavoritesUseCase())
            .thenAnswer((_) async => Right(tFavoriteIds));
        return cubit;
      },
      act: (cubit) => cubit.toggleFavorite('1'),
      expect: () => [
        const FavoritesState.loading(),
        FavoritesState.loaded(tFavoriteIds),
      ],
      verify: (_) {
        verify(() => mockToggleFavoriteUseCase('1')).called(1);
        verify(() => mockGetFavoritesUseCase()).called(1);
      },
    );

    blocTest<FavoritesCubit, FavoritesState>(
      'emits [error] when toggleFavorite fails',
      build: () {
        const tFailure = CacheFailure(message: 'Failed to toggle');
        when(() => mockToggleFavoriteUseCase(any()))
            .thenAnswer((_) async => const Left(tFailure));
        return cubit;
      },
      act: (cubit) => cubit.toggleFavorite('1'),
      expect: () => [
        const FavoritesState.error(CacheFailure(message: 'Failed to toggle')),
      ],
      verify: (_) {
        verify(() => mockToggleFavoriteUseCase('1')).called(1);
        verifyNever(() => mockGetFavoritesUseCase());
      },
    );
  });
}
