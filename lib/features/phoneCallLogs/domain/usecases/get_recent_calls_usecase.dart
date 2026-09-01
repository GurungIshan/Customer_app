import '../entities/call_log_entity.dart';
import '../repositories/call_log_repository.dart';

class GetRecentCallsUseCase {
  final PhoneCallLogRepository repository;

  GetRecentCallsUseCase(this.repository);

  Future<List<PhoneCallLogEntity>> call() async {
    return await repository.getRecentCalls();
  }
}
