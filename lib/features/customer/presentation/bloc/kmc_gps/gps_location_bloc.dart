import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mero_din_app/features/customer/domain/usecases/kmc_gps/get_gps_location_usecase.dart';
import 'gps_location_event.dart';
import 'gps_location_state.dart';

class GpsLocationBloc
    extends Bloc<GpsLocationEvent, GpsLocationState> {
  final GetGpsLocationUseCase getGpsLocationUseCase;

  GpsLocationBloc({
    required this.getGpsLocationUseCase,
  }) : super(GpsLocationInitial()) {
    on<FetchGpsLocationEvent>(_onFetchGpsLocation);
  }

  Future<void> _onFetchGpsLocation(
    FetchGpsLocationEvent event,
    Emitter<GpsLocationState> emit,
  ) async {
    final previousState = state;

    // Do not replace existing markers with a loading screen
    // whenever the GPS refreshes.
    if (previousState is! GpsLocationLoaded) {
      emit(GpsLocationLoading());
    }

    try {
      final devices = await getGpsLocationUseCase();

      emit(GpsLocationLoaded(devices: devices));
    } catch (e) {
      if (previousState is GpsLocationLoaded) {
        emit(previousState);
      } else {
        emit(
          GpsLocationError(
            message: e.toString(),
          ),
        );
      }
    }
  }
}