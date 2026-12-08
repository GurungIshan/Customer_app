import 'vehicle_history_entity.dart';

class VehicleHistoryDataEntity {
  final List<VehicleHistoryEntity> oldHistory;
  final List<VehicleHistoryEntity> todays;
  final List<VehicleHistoryEntity> future;

  const VehicleHistoryDataEntity({
    this.oldHistory = const [],
    this.todays = const [],
    this.future = const [],
  });
}