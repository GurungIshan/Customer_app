import 'package:mero_din_app/features/calls/domain/entities/call_log_entity.dart';
import 'package:mero_din_app/features/calls/domain/repositories/call_log_repository.dart';

class GetCallLogUseCase {
  final CallLogRepository repository;

  GetCallLogUseCase(this.repository);

  Future<List<CallLogGroupEntity>> call(
    String fromDate,
    String toDate,
    int teamInfoID,
  ) async {
    return await repository.getCallLogs(fromDate, toDate, teamInfoID);
  }
}
