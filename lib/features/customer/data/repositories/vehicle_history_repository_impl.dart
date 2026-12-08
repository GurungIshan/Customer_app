import 'package:mero_din_app/features/customer/data/datasource/vehicle_history_remote_datasource.dart';
import 'package:mero_din_app/features/customer/domain/entities/kmc_gps/vehicle_history_data_entity.dart';
import 'package:mero_din_app/features/customer/domain/repo/vehicle_history_repository.dart';

class VehicleHistoryRepositoryImpl implements VehicleHistoryRepository {
  final VehicleHistoryRemoteDataSource remoteDataSource;

  VehicleHistoryRepositoryImpl({required this.remoteDataSource});

  @override
  Future<VehicleHistoryDataEntity> getVehicleHistory() async {
    final response = await remoteDataSource.getVehicleHistory();

    if (!response.success) {
      throw Exception(response.message ?? 'Unable to fetch vehicle history');
    }

    return response.data;
  }
}
