import 'package:mero_din_app/features/event/domain/entities/event_entity.dart';

abstract class EventEvent {}

class LoadEvents extends EventEvent {
  String fromDate;
  String toDate;
  int teamInfoID;
  LoadEvents(this.fromDate, this.toDate, this.teamInfoID);
}

class AddNewEvent extends EventEvent {
  final EventEntity event;
  AddNewEvent(this.event);
}

class DeleteEvent extends EventEvent {
  final int eventID;

  DeleteEvent(this.eventID);
}

class UpdateEvent extends EventEvent {
  final EventEntity eventEntity;

  UpdateEvent(this.eventEntity);
}
