import 'package:mero_din_app/features/customer/domain/entities/kmc_gps/vehicle_history_data_entity.dart';
import 'package:mero_din_app/features/customer/domain/repo/vehicle_history_repository.dart';

class GetVehicleHistoryUseCase {
  final VehicleHistoryRepository repository;

  GetVehicleHistoryUseCase({required this.repository});

  Future<VehicleHistoryDataEntity> call() {
    return repository.getVehicleHistory();
  }
}
