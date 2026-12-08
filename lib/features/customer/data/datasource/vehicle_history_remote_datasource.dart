import 'package:dio/dio.dart';
import 'package:mero_din_app/features/customer/data/models/kmc_gps/vehicle_history_model.dart';
import '../../../../core/constants/api_constants.dart';

abstract class VehicleHistoryRemoteDataSource {
  Future<VehicleHistoryResponseModel> getVehicleHistory();
}

class VehicleHistoryRemoteDataSourceImpl
    implements VehicleHistoryRemoteDataSource {
  final Dio dio;

  VehicleHistoryRemoteDataSourceImpl({required this.dio});

  @override
  Future<VehicleHistoryResponseModel> getVehicleHistory() async {
    final response = await dio.get(
      '${ApiConstants.baseUrl}${ApiConstants.garbageCollection}',
    );

    if (response.statusCode == 200) {
      return VehicleHistoryResponseModel.fromJson(
        Map<String, dynamic>.from(response.data),
      );
    }

    throw Exception('Failed to fetch vehicle history');
  }
}
