import 'package:mero_din_app/core/errors/no_internet_exception.dart';
import 'package:mero_din_app/core/network/api_response.dart';
import 'package:mero_din_app/core/network/network_info.dart';
import 'package:mero_din_app/features/calls/data/datasources/call_log_remote_datasource.dart';
import 'package:mero_din_app/features/calls/data/models/call_log_model.dart';
import 'package:mero_din_app/features/calls/domain/entities/call_log_entity.dart';
import 'package:mero_din_app/features/calls/domain/repositories/call_log_repository.dart';

// import 'package:mero_din_app/features/CallLog/domain/repositories/CallLog_repository.dart';

class CallLogRepositoryImpl implements CallLogRepository {
  final CallLogRemoteDatasource remoteDataSource;
  final NetworkInfo networkInfo;

  CallLogRepositoryImpl(this.remoteDataSource, this.networkInfo);

  @override
  Future<List<CallLogGroupEntity>> getCallLogs(
    String fromDate,
    String toDate,
    int teamInfoID,
  ) async {
    final result = await remoteDataSource.getCallLog(
      fromDate,
      toDate,
      teamInfoID,
    );

    return result;
  }

  @override
  Future<void> addCallLog(CallLogEntity callLog) async {
    final model = CallLogModel(
      id: callLog.id,
      phoneNo: callLog.phoneNo,
      name: callLog.name,
      address: callLog.address,
      callDate: callLog.callDate,
      callTime: callLog.callTime,
      callRecieveBy: callLog.callRecieveBy,
      callReceivedByName: callLog.callReceivedByName,
      purpose: callLog.purpose,
      createdByName: callLog.createdByName,
      createdDate: callLog.createdDate,
      createdByPhoto: callLog.createdByPhoto,
      lastModifiedByName: callLog.lastModifiedByName,
      lastModifiedDate: callLog.lastModifiedDate,
      lastModifiedPhoto: callLog.lastModifiedPhoto,
      teamInfoId: callLog.teamInfoId,
    );
    await remoteDataSource.addCallLog(model);
  }

  @override
  Future<ApiResponse<void>> deleteCallLog(int callLogId) async {
    try {
      return await remoteDataSource.deleteCallLog(callLogId);
    } catch (e) {
      if (!await networkInfo.isConnected) {
        throw NoInternetException();
      }
      rethrow;
    }
  }

  @override
  Future<ApiResponse<void>> updateCallLog(CallLogEntity callLog) async {
    final model = CallLogModel(
      id: callLog.id,
      phoneNo: callLog.phoneNo,
      name: callLog.name,
      address: callLog.address,
      callDate: callLog.callDate,
      callTime: callLog.callTime,
      callRecieveBy: callLog.callRecieveBy,
      callReceivedByName: callLog.callReceivedByName,
      purpose: callLog.purpose,
      createdByName: callLog.createdByName,
      createdDate: callLog.createdDate,
      createdByPhoto: callLog.createdByPhoto,
      lastModifiedByName: callLog.lastModifiedByName,
      lastModifiedDate: callLog.lastModifiedDate,
      lastModifiedPhoto: callLog.lastModifiedPhoto,
      teamInfoId: callLog.teamInfoId,
    );
    try {
      return await remoteDataSource.updateCallLog(model);
    } catch (e) {
      if (!await networkInfo.isConnected) {
        throw NoInternetException();
      }
      rethrow;
    }
  }
}
