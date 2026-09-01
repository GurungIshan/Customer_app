import 'package:mero_din_app/core/network/api_response.dart';
import 'package:mero_din_app/features/notes/domain/entities/notes_entity.dart';

abstract class NotesRepository {
  Future<List<NotesEntity>> getNotes(
    // String fromDate,
    // String toDate,
    int teamInfoID,
  );
  Future<ApiResponse<void>> addNotes(NotesEntity notes);
  Future<ApiResponse<void>> deleteNotes(int notesId);
  Future<ApiResponse<void>> updateNotes(NotesEntity notes);
}
