import 'package:mero_din_app/core/errors/no_internet_exception.dart';
import 'package:mero_din_app/core/network/api_response.dart';
import 'package:mero_din_app/core/network/network_info.dart';
import 'package:mero_din_app/features/schedule/data/datasources/schedule_remote_datasource.dart';
import 'package:mero_din_app/features/schedule/data/models/schedule_model.dart';
import 'package:mero_din_app/features/schedule/domain/entities/schedule_entity.dart';
import 'package:mero_din_app/features/schedule/domain/repositories/schedule_repository.dart';
import '../../domain/entities/get_schedule_entity.dart';

class ScheduleRepositoryImpl implements ScheduleRepository {
  final ScheduleRemoteDataSource remoteDataSource;
  final NetworkInfo networkInfo;
  ScheduleRepositoryImpl(this.remoteDataSource, this.networkInfo);

  @override
  Future<List<ScheduleGroupEntity>> getSchedules(
    String fromDate,
    String toDate,
    int teamInfoID,
  ) async {
    final result = await remoteDataSource.getSchedules(
      fromDate,
      toDate,
      teamInfoID,
    );
    return result;
  }

  @override
  Future<void> addSchedule(ScheduleEntity schedule) async {
    final model = ScheduleModel(
      id: schedule.id,
      title: schedule.title,
      endTime: schedule.endTime,
      scheduleDate: schedule.scheduleDate,
      scheduleTime: schedule.scheduleTime,
      guest: schedule.guest,
      priority: schedule.priority,
      visibility: schedule.visibility,
      description: schedule.description,
      teamInfoId: schedule.teamInfoId,
    );
    await remoteDataSource.addSchedule(model);
  }

  @override
  Future<ApiResponse<void>> deleteSchedule(int scheduleId) async {
    try {
      return await remoteDataSource.deleteSchedule(scheduleId);
    } catch (e) {
      if (!await networkInfo.isConnected) {
        throw NoInternetException();
      }
      rethrow;
    }
  }

  @override
  Future<ApiResponse<void>> updateSchedule(ScheduleEntity schedule) async {
    final scheduleData = ScheduleModel(
      id: schedule.id,
      title: schedule.title,
      endTime: schedule.endTime,
      scheduleDate: schedule.scheduleDate,
      scheduleTime: schedule.scheduleTime,
      guest: schedule.guest,
      priority: schedule.priority,
      visibility: schedule.visibility,
      description: schedule.description,
      teamInfoId: schedule.teamInfoId,
    );
    try {
      return await remoteDataSource.updateSchedule(scheduleData);
    } catch (e) {
      if (!await networkInfo.isConnected) {
        throw NoInternetException();
      }
      rethrow;
    }
  }
}
