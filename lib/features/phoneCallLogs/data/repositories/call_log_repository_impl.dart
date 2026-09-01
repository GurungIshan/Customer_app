import 'package:mero_din_app/features/phoneCallLogs/data/datasources/call_log_datasource.dart';
import 'package:mero_din_app/features/phoneCallLogs/domain/entities/call_log_entity.dart';
import 'package:mero_din_app/features/phoneCallLogs/domain/repositories/call_log_repository.dart';

class PhoneCallLogRepositoryImpl implements PhoneCallLogRepository {
  final PhoneCallLogDataSource dataSource;

  PhoneCallLogRepositoryImpl(this.dataSource);

  @override
  Future<List<PhoneCallLogEntity>> getRecentCalls() async {
    return await dataSource.fetchRecentCalls();
  }
}
