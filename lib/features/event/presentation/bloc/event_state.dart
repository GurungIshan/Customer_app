import 'package:mero_din_app/features/event/domain/entities/event_entity.dart';
import 'package:mero_din_app/features/event/domain/entities/get_event_entity.dart';

abstract class EventState {}

class EventInitial extends EventState {}

class EventLoading extends EventState {}

class EventLoaded extends EventState {
  final List<EventEntity> events;
  EventLoaded(this.events);
}

class GetEventLoaded extends EventState {
  final List<EventGroupEntity> events;
  GetEventLoaded(this.events);
}

class EventSuccess extends EventState {}

class EventError extends EventState {
  final String message;
  EventError(this.message);
}
