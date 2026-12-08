import 'package:mero_din_app/features/customer/domain/entities/kmc_gps/vehicle_history_data_entity.dart';
import 'package:mero_din_app/features/customer/domain/entities/kmc_gps/vehicle_history_entity.dart';

class VehicleHistoryResponseModel {
  final VehicleHistoryDataModel data;
  final String? message;
  final bool success;

  const VehicleHistoryResponseModel({
    required this.data,
    this.message,
    required this.success,
  });

  factory VehicleHistoryResponseModel.fromJson(Map<String, dynamic> json) {
    return VehicleHistoryResponseModel(
      data: VehicleHistoryDataModel.fromJson(
        json['Data'] is Map ? Map<String, dynamic>.from(json['Data']) : {},
      ),
      message: json['Message']?.toString(),
      success: json['Success'] ?? false,
    );
  }
}

class VehicleHistoryDataModel extends VehicleHistoryDataEntity {
  const VehicleHistoryDataModel({super.oldHistory, super.todays, super.future});

  factory VehicleHistoryDataModel.fromJson(Map<String, dynamic> json) {
    List<VehicleHistoryEntity> parseList(dynamic value) {
      if (value is! List) return [];

      return value
          .whereType<Map>()
          .map(
            (item) =>
                VehicleHistoryModel.fromJson(Map<String, dynamic>.from(item)),
          )
          .toList();
    }

    return VehicleHistoryDataModel(
      oldHistory: parseList(json['OldHistory']),
      todays: parseList(json['Todays']),
      future: parseList(json['Future']),
    );
  }
}

class VehicleHistoryModel extends VehicleHistoryEntity {
  const VehicleHistoryModel({
    super.vehicleTripId,
    super.vehicleId,
    super.vehicleName,
    super.tripDate,
    super.departure,
    super.arrival,
    super.driverId,
    super.driverName,
    super.safaiSebakIds,
    super.status,
    super.createdDate,
    super.areaCodeName,
    super.collectionType,
    super.imei,
  });

  factory VehicleHistoryModel.fromJson(Map<String, dynamic> json) {
    return VehicleHistoryModel(
      vehicleTripId: json['VehicleTripID'] is num
          ? (json['VehicleTripID'] as num).toInt()
          : int.tryParse('${json['VehicleTripID']}'),
      vehicleId: json['VehicleID'] is num
          ? (json['VehicleID'] as num).toInt()
          : int.tryParse('${json['VehicleID']}'),
      vehicleName: json['VehicleName']?.toString(),
      tripDate: json['TripDate']?.toString(),
      departure: json['Departure']?.toString(),
      arrival: json['Arrival']?.toString(),
      driverId: json['DriverID'] is num
          ? (json['DriverID'] as num).toInt()
          : int.tryParse('${json['DriverID']}'),
      driverName: json['DriverName']?.toString(),
      safaiSebakIds: json['SafaiSebakIds'],
      status: json['Status'] is num
          ? (json['Status'] as num).toInt()
          : int.tryParse('${json['Status']}'),
      createdDate: DateTime.tryParse(json['CreatedDate']?.toString() ?? ''),
      areaCodeName: json['AreaCodeName'] is List
          ? (json['AreaCodeName'] as List).map((e) => e.toString()).toList()
          : [],
      collectionType: json['CollectionType'] is num
          ? (json['CollectionType'] as num).toInt()
          : int.tryParse('${json['CollectionType']}'),
      imei: json['IMEI']?.toString(),
    );
  }
}
