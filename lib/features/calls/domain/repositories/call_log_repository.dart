import 'package:mero_din_app/core/network/api_response.dart';
import 'package:mero_din_app/features/calls/domain/entities/call_log_entity.dart';

abstract class CallLogRepository {
  Future<List<CallLogGroupEntity>> getCallLogs(
    String fromDate,
    String toDate,
    int teamInfoID,
  );
  Future<void> addCallLog(CallLogEntity callLog);
  Future<ApiResponse<void>> deleteCallLog(int callLogId);
  Future<ApiResponse<void>> updateCallLog(CallLogEntity callLog);
}
