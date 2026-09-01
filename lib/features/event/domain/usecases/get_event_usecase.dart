import 'package:mero_din_app/features/event/domain/entities/get_event_entity.dart';

import '../repositories/event_repository.dart';

class GetEventUseCase {
  final EventRepository repository;

  GetEventUseCase(this.repository);

  Future<List<EventGroupEntity>> call(
    String fromDate,
    String toDate,
    int teamInfoID,
  ) async {
    return await repository.getEvents(fromDate, toDate, teamInfoID);
  }
}
