import 'package:mero_din_app/features/calls/domain/entities/call_log_entity.dart';

abstract class CallLogEvent {}

class LoadCallLogs extends CallLogEvent {
  String fromDate;
  String toDate;
  int teamInfoID;
  LoadCallLogs(this.fromDate, this.toDate, this.teamInfoID);
}

class AddNewCallLog extends CallLogEvent {
  final CallLogEntity callLog;
  AddNewCallLog(this.callLog);
}

class DeleteCallLog extends CallLogEvent {
  final int callLogID;

  DeleteCallLog(this.callLogID);
}

class UpdateCallLog extends CallLogEvent {
  final CallLogEntity callLogEntity;

  UpdateCallLog(this.callLogEntity);
}
