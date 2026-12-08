import 'package:mero_din_app/features/customer/domain/entities/kmc_gps/vehicle_history_data_entity.dart';

abstract class VehicleHistoryState {}

class VehicleHistoryInitial extends VehicleHistoryState {}

class VehicleHistoryLoading extends VehicleHistoryState {}

class VehicleHistoryLoaded extends VehicleHistoryState {
  final VehicleHistoryDataEntity history;

  VehicleHistoryLoaded({required this.history});
}

class VehicleHistoryError extends VehicleHistoryState {
  final String message;

  VehicleHistoryError({required this.message});
}
