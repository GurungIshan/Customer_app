import 'dart:convert';

import 'package:mero_din_app/features/customer/domain/entities/kmc_gps/location_device_entity.dart';

class KmcLocationResponseModel {
  final bool success;
  final String? message;
  final Map<String, LocationDeviceModel> data;

  const KmcLocationResponseModel({
    required this.success,
    this.message,
    required this.data,
  });

  factory KmcLocationResponseModel.fromJson(Map<String, dynamic> json) {
    final rawData = json['data'];

    final Map<String, dynamic> decodedData;

    if (rawData is String) {
      decodedData = jsonDecode(rawData) as Map<String, dynamic>;
    } else if (rawData is Map) {
      decodedData = Map<String, dynamic>.from(rawData);
    } else {
      decodedData = {};
    }

    return KmcLocationResponseModel(
      success: json['success'] ?? false,
      message: json['message']?.toString(),
      data: decodedData.map(
        (key, value) => MapEntry(
          key,
          LocationDeviceModel.fromJson(Map<String, dynamic>.from(value)),
        ),
      ),
    );
  }
}

class LocationDeviceModel extends LocationDeviceEntity {
  const LocationDeviceModel({
    required super.name,
    required super.dtServer,
    required super.dtTracker,
    required super.lat,
    required super.lng,
    required super.altitude,
    required super.angle,
    required super.speed,
    super.params,
    required super.locValid,
  });

  factory LocationDeviceModel.fromJson(Map<String, dynamic> json) {
    return LocationDeviceModel(
      name: json['name']?.toString() ?? '',
      dtServer: json['dt_server']?.toString() ?? '',
      dtTracker: json['dt_tracker']?.toString() ?? '',
      lat: json['lat']?.toString() ?? '',
      lng: json['lng']?.toString() ?? '',
      altitude: json['altitude']?.toString() ?? '',
      angle: json['angle']?.toString() ?? '',
      speed: json['speed']?.toString() ?? '',
      params: json['params'] is Map
          ? Map<String, dynamic>.from(json['params'])
          : null,
      locValid: json['loc_valid']?.toString() ?? '',
    );
  }
}
