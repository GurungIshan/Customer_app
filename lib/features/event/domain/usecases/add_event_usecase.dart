import '../repositories/event_repository.dart';
import '../entities/event_entity.dart';

class AddEventUseCase {
  final EventRepository repository;

  AddEventUseCase(this.repository);

  Future<void> call(EventEntity event) async {
    await repository.addEvent(event);
  }
}
