import 'package:mero_din_app/features/calls/domain/entities/call_log_entity.dart';

abstract class CallLogState {}

class CallLogInitial extends CallLogState {}

class CallLogLoading extends CallLogState {}

class CallLogLoaded extends CallLogState {
  final List<CallLogEntity> callLogs;
  CallLogLoaded(this.callLogs);
}

class GetCallLogLoaded extends CallLogState {
  final List<CallLogGroupEntity> callLogs;
  GetCallLogLoaded(this.callLogs);
}

class CallLogSuccess extends CallLogState {}

class CallLogError extends CallLogState {
  final String message;
  CallLogError(this.message);
}
