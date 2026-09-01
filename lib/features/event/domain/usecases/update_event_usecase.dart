import 'package:mero_din_app/core/network/api_response.dart';
import 'package:mero_din_app/features/event/domain/entities/event_entity.dart';
import 'package:mero_din_app/features/event/domain/repositories/event_repository.dart';

class UpdateEventUsecase {
  final EventRepository repository;

  UpdateEventUsecase(this.repository);

  Future<ApiResponse> execute(EventEntity event) async {
    return await repository.updateEvent(event);
  }
}
