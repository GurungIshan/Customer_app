import 'package:mero_din_app/core/network/api_response.dart';
import 'package:mero_din_app/features/event/domain/entities/get_event_entity.dart';

import '../entities/event_entity.dart';

abstract class EventRepository {
  Future<List<EventGroupEntity>> getEvents(
    String fromDate,
    String toDate,
    int teamInfoID,
  );
  Future<void> addEvent(EventEntity event);
  Future<ApiResponse<void>> deleteEvent(int eventId);
  Future<ApiResponse<void>> updateEvent(EventEntity event);
}
