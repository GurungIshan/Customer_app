import 'package:mero_din_app/features/customer/domain/entities/kmc_gps/location_device_entity.dart';
import 'package:mero_din_app/features/customer/domain/repo/gps_location_repository.dart';

class GetGpsLocationUseCase {
  final GpsLocationRepository repository;

  GetGpsLocationUseCase({required this.repository});

  Future<List<LocationDeviceEntity>> call() {
    return repository.getGpsLocation();
  }
}
