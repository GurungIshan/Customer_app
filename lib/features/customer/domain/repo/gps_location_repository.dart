import 'package:mero_din_app/features/customer/domain/entities/kmc_gps/location_device_entity.dart';

abstract class GpsLocationRepository {
  Future<List<LocationDeviceEntity>> getGpsLocation();
}