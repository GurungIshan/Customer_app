import '../../domain/entities/call_log_entity.dart';

abstract class PhoneCallLogRepository {
  Future<List<PhoneCallLogEntity>> getRecentCalls();
}
