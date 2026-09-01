import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mero_din_app/features/calls/domain/usecases/add_call_log_usecase.dart';
import 'package:mero_din_app/features/calls/domain/usecases/delete_call_log_usecase.dart';
import 'package:mero_din_app/features/calls/domain/usecases/get_call_log_usecase.dart';
import 'package:mero_din_app/features/calls/domain/usecases/update_call_log_usecase.dart';
import 'package:mero_din_app/features/calls/presentation/bloc/call_log_event.dart';
import 'package:mero_din_app/features/calls/presentation/bloc/call_log_state.dart';

class CallLogBloc extends Bloc<CallLogEvent, CallLogState> {
  final GetCallLogUseCase getCallLogs;
  final AddCallLogUseCase addCallLog;
  final DeleteCallLogUsecase deleteCallLog;
  final UpdateCallLogUsecase updateCallLog;

  CallLogBloc(
    this.getCallLogs,
    this.addCallLog,
    this.deleteCallLog,
    this.updateCallLog,
  ) : super(CallLogInitial()) {
    on<LoadCallLogs>((callLog, emit) async {
      emit(CallLogLoading());
      try {
        final callLogs = await getCallLogs(
          callLog.fromDate,
          callLog.toDate,
          callLog.teamInfoID,
        );
        emit(GetCallLogLoaded(callLogs));
      } catch (e) {
        emit(CallLogError(e.toString()));
      }
    });

    on<AddNewCallLog>((callLog, emit) async {
      try {
        await addCallLog(callLog.callLog);
        emit(CallLogSuccess());
      } catch (e) {
        emit(CallLogError(e.toString()));
      }
    });
    on<DeleteCallLog>((callLog, emit) async {
      emit(CallLogLoading());
      try {
        final response = await deleteCallLog.execute(callLog.callLogID);
        if (response.success) {
          emit(CallLogSuccess());
        } else {
          emit(CallLogError(response.message));
        }
      } catch (e) {
        emit(CallLogError(e.toString()));
      }
    });
    on<UpdateCallLog>((callLog, emit) async {
      emit(CallLogLoading());
      try {
        final response = await updateCallLog.execute(callLog.callLogEntity);
        if (response.success) {
          emit(CallLogSuccess());
        } else {
          emit(CallLogError(response.message));
        }
      } catch (e) {
        emit(CallLogError(e.toString()));
      }
    });
  }
}
