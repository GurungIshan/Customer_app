import 'package:mero_din_app/core/network/api_response.dart';
import 'package:mero_din_app/features/notes/domain/entities/notes_entity.dart';
import 'package:mero_din_app/features/notes/domain/repositories/notes_repository.dart';

class AddNotesUseCase {
  final NotesRepository repository;

  AddNotesUseCase(this.repository);

  Future<ApiResponse> call(NotesEntity notes) async {
    return await repository.addNotes(notes);
  }
}
