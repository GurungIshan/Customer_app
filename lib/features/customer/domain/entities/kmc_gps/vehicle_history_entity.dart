class VehicleHistoryEntity {
  final int? vehicleTripId;
  final int? vehicleId;
  final String? vehicleName;
  final String? tripDate;
  final String? departure;
  final String? arrival;
  final int? driverId;
  final String? driverName;
  final dynamic safaiSebakIds;
  final int? status;
  final DateTime? createdDate;
  final List<String> areaCodeName;
  final int? collectionType;
  final String? imei;

  const VehicleHistoryEntity({
    this.vehicleTripId,
    this.vehicleId,
    this.vehicleName,
    this.tripDate,
    this.departure,
    this.arrival,
    this.driverId,
    this.driverName,
    this.safaiSebakIds,
    this.status,
    this.createdDate,
    this.areaCodeName = const [],
    this.collectionType,
    this.imei,
  });
}