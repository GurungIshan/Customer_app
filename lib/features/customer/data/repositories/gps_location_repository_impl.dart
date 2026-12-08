import 'package:mero_din_app/features/customer/data/datasource/gps_location_remote_datasource.dart';
import 'package:mero_din_app/features/customer/domain/entities/kmc_gps/location_device_entity.dart';
import 'package:mero_din_app/features/customer/domain/repo/gps_location_repository.dart';

class GpsLocationRepositoryImpl implements GpsLocationRepository {
  final GpsLocationRemoteDataSource remoteDataSource;

  GpsLocationRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<LocationDeviceEntity>> getGpsLocation() async {
    final response = await remoteDataSource.getGpsLocation();

    if (!response.success) {
      throw Exception(response.message ?? 'Unable to fetch GPS location');
    }

    return response.data.values.toList();
  }
}
