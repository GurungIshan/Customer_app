import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mero_din_app/features/meeting/domain/usecases/add_meeting_usecase.dart';
import 'package:mero_din_app/features/meeting/domain/usecases/delete_meeting_usecase.dart';
import 'package:mero_din_app/features/meeting/domain/usecases/get_meeting_usecase.dart';
import 'package:mero_din_app/features/meeting/domain/usecases/update_meeting_usecase.dart';
import 'package:mero_din_app/features/meeting/presentation/bloc/meeting_event.dart';
import 'package:mero_din_app/features/meeting/presentation/bloc/meeting_state.dart';

class MeetingBloc extends Bloc<MeetingEvent, MeetingState> {
  final GetMeetingUseCase getMeetings;
  final AddMeetingUseCase addMeeting;
  final DeleteMeetingUsecase deleteMeeting;
  final UpdateMeetingUsecase updateMeeting;

  MeetingBloc(
    this.getMeetings,
    this.addMeeting,
    this.deleteMeeting,
    this.updateMeeting,
  ) : super(MeetingInitial()) {
    on<LoadMeetings>((meeting, emit) async {
      emit(MeetingLoading());
      try {
        final meetings = await getMeetings(
          meeting.fromDate,
          meeting.toDate,
          meeting.teamInfoID,
        );
        emit(GetMeetingLoaded(meetings));
      } catch (e) {
        emit(MeetingError(e.toString()));
      }
    });

    on<AddNewMeeting>((meeting, emit) async {
      try {
        await addMeeting(meeting.meeting);
        emit(MeetingSuccess());
      } catch (e) {
        emit(MeetingError(e.toString()));
      }
    });
    on<DeleteMeeting>((meeting, emit) async {
      emit(MeetingLoading());
      try {
        final response = await deleteMeeting.execute(meeting.meetingID);
        if (response.success) {
          emit(MeetingSuccess());
        } else {
          emit(MeetingError(response.message));
        }
      } catch (e) {
        emit(MeetingError(e.toString()));
      }
    });
    on<UpdateMeeting>((meeting, emit) async {
      emit(MeetingLoading());
      try {
        final response = await updateMeeting.execute(meeting.meetingEntity);
        if (response.success) {
          emit(MeetingSuccess());
        } else {
          emit(MeetingError(response.message));
        }
      } catch (e) {
        emit(MeetingError(e.toString()));
      }
    });
  }
}
