import 'package:mero_din_app/core/network/api_response.dart';
import 'package:mero_din_app/features/calls/domain/repositories/call_log_repository.dart';

class DeleteCallLogUsecase {
  final CallLogRepository repository;

  DeleteCallLogUsecase(this.repository);

  Future<ApiResponse> execute(int callLogID) async {
    return await repository.deleteCallLog(callLogID);
  }
}
