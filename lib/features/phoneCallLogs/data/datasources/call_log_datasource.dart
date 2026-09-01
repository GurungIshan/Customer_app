import '../../domain/entities/call_log_entity.dart';
import 'package:call_log/call_log.dart';

class PhoneCallLogDataSource {
  Future<List<PhoneCallLogEntity>> fetchRecentCalls() async {
    final entries = await CallLog.get();
    return entries.map((e) {
      return PhoneCallLogEntity(
        number: e.number ?? '',
        name: e.name,
        duration: e.duration ?? 0,
        timestamp: DateTime.fromMillisecondsSinceEpoch(e.timestamp ?? 0),
        type: e.callType.toString(),
      );
    }).toList();
  }
}
