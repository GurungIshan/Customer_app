import 'package:mero_din_app/features/customer/domain/entities/kmc_gps/location_device_entity.dart';

abstract class GpsLocationState {}

class GpsLocationInitial extends GpsLocationState {}

class GpsLocationLoading extends GpsLocationState {}

class GpsLocationLoaded extends GpsLocationState {
  final List<LocationDeviceEntity> devices;

  GpsLocationLoaded({required this.devices});
}

class GpsLocationError extends GpsLocationState {
  final String message;

  GpsLocationError({required this.message});
}
