import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hotel_booking_app/domain/usecases/get_hotels_usecase.dart';
import 'package:hotel_booking_app/presentation/pages/hotels/hotels_state.dart';

class HotelsCubit extends Cubit<HotelsState> {
  final GetHotelsUseCase _getHotelsUseCase;

  HotelsCubit(this._getHotelsUseCase) : super(const HotelsState.initial());

  Future<void> loadHotels() async {
    emit(const HotelsState.loading());

    final result = await _getHotelsUseCase();

    result.fold(
      (failure) => emit(HotelsState.error(failure)),
      (hotels) => emit(HotelsState.loaded(hotels)),
    );
  }
}
