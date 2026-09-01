import 'package:mero_din_app/features/notes/domain/entities/notes_entity.dart';

abstract class NotesEvent {}

class LoadNotes extends NotesEvent {
  // String fromDate;
  // String toDate;
  int teamInfoID;
  LoadNotes(
    // this.fromDate, this.toDate,
    this.teamInfoID,
  );
}

class AddNewNotes extends NotesEvent {
  final NotesEntity notes;
  AddNewNotes(this.notes);
}

class DeleteNotes extends NotesEvent {
  final int notesID;

  DeleteNotes(this.notesID);
}

class UpdateNotes extends NotesEvent {
  final NotesEntity notesEntity;

  UpdateNotes(this.notesEntity);
}
