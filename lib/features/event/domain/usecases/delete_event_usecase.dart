import 'package:mero_din_app/core/network/api_response.dart';
import 'package:mero_din_app/features/event/domain/repositories/event_repository.dart';

class DeleteEventUsecase {
  final EventRepository repository;

  DeleteEventUsecase(this.repository);

  Future<ApiResponse> execute(int evenID) async {
    return await repository.deleteEvent(evenID);
  }
}
