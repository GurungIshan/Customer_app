import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mero_din_app/features/event/domain/usecases/add_event_usecase.dart';
import 'package:mero_din_app/features/event/domain/usecases/delete_event_usecase.dart';
import 'package:mero_din_app/features/event/domain/usecases/get_event_usecase.dart';
import 'package:mero_din_app/features/event/domain/usecases/update_event_usecase.dart';
import 'package:mero_din_app/features/event/presentation/bloc/event_event.dart';
import 'package:mero_din_app/features/event/presentation/bloc/event_state.dart';

class EventBloc extends Bloc<EventEvent, EventState> {
  final GetEventUseCase getEvents;
  final AddEventUseCase addEvent;
  final DeleteEventUsecase deleteEvent;
  final UpdateEventUsecase updateEvent;

  EventBloc(this.getEvents, this.addEvent, this.deleteEvent, this.updateEvent)
    : super(EventInitial()) {
    on<LoadEvents>((event, emit) async {
      emit(EventLoading());
      try {
        final events = await getEvents(
          event.fromDate,
          event.toDate,
          event.teamInfoID,
        );
        emit(GetEventLoaded(events));
      } catch (e) {
        emit(EventError(e.toString()));
      }
    });

    on<AddNewEvent>((event, emit) async {
      try {
        await addEvent(event.event);
        emit(EventSuccess());
      } catch (e) {
        emit(EventError(e.toString()));
      }
    });
    on<DeleteEvent>((event, emit) async {
      emit(EventLoading());
      try {
        final response = await deleteEvent.execute(event.eventID);
        if (response.success) {
          emit(EventSuccess());
        } else {
          emit(EventError(response.message));
        }
      } catch (e) {
        emit(EventError(e.toString()));
      }
    });
    on<UpdateEvent>((event, emit) async {
      emit(EventLoading());
      try {
        final response = await updateEvent.execute(event.eventEntity);
        if (response.success) {
          emit(EventSuccess());
        } else {
          emit(EventError(response.message));
        }
      } catch (e) {
        emit(EventError(e.toString()));
      }
    });
  }
}
