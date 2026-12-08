import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mero_din_app/features/customer/domain/usecases/kmc_gps/get_vehicle_history_usecase.dart';
import 'vehicle_history_event.dart';
import 'vehicle_history_state.dart';

class VehicleHistoryBloc
    extends Bloc<VehicleHistoryEvent, VehicleHistoryState> {
  final GetVehicleHistoryUseCase getVehicleHistoryUseCase;

  VehicleHistoryBloc({
    required this.getVehicleHistoryUseCase,
  }) : super(VehicleHistoryInitial()) {
    on<FetchVehicleHistoryEvent>(_onFetchVehicleHistory);
  }

  Future<void> _onFetchVehicleHistory(
    FetchVehicleHistoryEvent event,
    Emitter<VehicleHistoryState> emit,
  ) async {
    emit(VehicleHistoryLoading());

    try {
      final history = await getVehicleHistoryUseCase();

      emit(VehicleHistoryLoaded(history: history));
    } catch (e) {
      emit(
        VehicleHistoryError(
          message: e.toString(),
        ),
      );
    }
  }
}