import 'package:mero_din_app/features/notes/domain/entities/notes_entity.dart';
import 'package:mero_din_app/features/notes/domain/repositories/notes_repository.dart';

class GetNotesUseCase {
  final NotesRepository repository;

  GetNotesUseCase(this.repository);

  Future<List<NotesEntity>> call(
    // String fromDate,
    // String toDate,
    int teamInfoID,
  ) async {
    return await repository.getNotes(teamInfoID);
  }
}
