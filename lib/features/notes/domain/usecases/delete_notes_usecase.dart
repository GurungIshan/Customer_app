import 'package:mero_din_app/core/network/api_response.dart';
import 'package:mero_din_app/features/notes/domain/repositories/notes_repository.dart';

class DeleteNotesUsecase {
  final NotesRepository repository;

  DeleteNotesUsecase(this.repository);

  Future<ApiResponse> execute(int notesID) async {
    return await repository.deleteNotes(notesID);
  }
}
