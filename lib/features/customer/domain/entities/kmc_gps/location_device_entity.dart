class LocationDeviceEntity {
  final String name;
  final String dtServer;
  final String dtTracker;
  final String lat;
  final String lng;
  final String altitude;
  final String angle;
  final String speed;
  final Map<String, dynamic>? params;
  final String locValid;

  const LocationDeviceEntity({
    required this.name,
    required this.dtServer,
    required this.dtTracker,
    required this.lat,
    required this.lng,
    required this.altitude,
    required this.angle,
    required this.speed,
    this.params,
    required this.locValid,
  });
}