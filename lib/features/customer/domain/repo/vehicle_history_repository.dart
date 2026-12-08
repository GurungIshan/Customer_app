import 'package:mero_din_app/features/customer/domain/entities/kmc_gps/vehicle_history_data_entity.dart';

abstract class VehicleHistoryRepository {
  Future<VehicleHistoryDataEntity> getVehicleHistory();
}