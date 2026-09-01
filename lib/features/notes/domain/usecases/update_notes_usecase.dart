import 'package:mero_din_app/core/network/api_response.dart';
import 'package:mero_din_app/features/notes/domain/entities/notes_entity.dart';
import 'package:mero_din_app/features/notes/domain/repositories/notes_repository.dart';

class UpdateNotesUsecase {
  final NotesRepository repository;

  UpdateNotesUsecase(this.repository);

  Future<ApiResponse> execute(NotesEntity notes) async {
    return await repository.updateNotes(notes);
  }
}
