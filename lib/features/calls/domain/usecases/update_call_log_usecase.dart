import 'package:mero_din_app/core/network/api_response.dart';
import 'package:mero_din_app/features/calls/domain/entities/call_log_entity.dart';
import 'package:mero_din_app/features/calls/domain/repositories/call_log_repository.dart';

class UpdateCallLogUsecase {
  final CallLogRepository repository;

  UpdateCallLogUsecase(this.repository);

  Future<ApiResponse> execute(CallLogEntity callLog) async {
    return await repository.updateCallLog(callLog);
  }
}
