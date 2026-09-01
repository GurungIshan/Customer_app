import 'package:mero_din_app/features/calls/domain/entities/call_log_entity.dart';
import 'package:mero_din_app/features/calls/domain/repositories/call_log_repository.dart';

class AddCallLogUseCase {
  final CallLogRepository repository;

  AddCallLogUseCase(this.repository);

  Future<void> call(CallLogEntity callLog) async {
    await repository.addCallLog(callLog);
  }
}
