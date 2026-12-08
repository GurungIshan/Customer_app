import 'dart:io';

import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:mero_din_app/features/customer/domain/entities/kmc_gps/location_device_entity.dart';

class VehicleMarkerHelper {
  static Future<Set<Marker>> createMarkers(
    List<LocationDeviceEntity> devices,
  ) async {
    final Set<Marker> markers = {};

    for (final device in devices) {
      final latitude = double.tryParse(device.lat);
      final longitude = double.tryParse(device.lng);

      if (latitude == null ||
          longitude == null ||
          latitude == 0 ||
          longitude == 0) {
        continue;
      }

      final bool isMoving =
          (double.tryParse(device.speed) ?? 0) > 0;

      final String asset = isMoving
          ? (Platform.isIOS
              ? 'assets/icons/green_truck-2.png'
              : 'assets/icons/green_truck.png')
          : (Platform.isIOS
              ? 'assets/icons/red_truck_2.png'
              : 'assets/icons/red_truck.png');

      final icon = await BitmapDescriptor.asset(
        ImageConfiguration.empty,
        asset,
      );

      markers.add(
        Marker(
          markerId: MarkerId(device.name),
          position: LatLng(latitude, longitude),
          icon: icon,
          rotation: double.tryParse(device.angle) ?? 0,
          anchor: const Offset(0.5, 0.5),
          flat: true,
          draggable: false,
          zIndex: 2,
          infoWindow: InfoWindow(
            title: 'Garbage Truck (${device.name})',
            snippet: 'Speed: ${device.speed} km/h',
          ),
        ),
      );
    }

    return markers;
  }
}