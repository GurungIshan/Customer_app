import 'package:mero_din_app/features/notes/domain/entities/notes_entity.dart';

abstract class NotesState {}

class NotesInitial extends NotesState {}

class NotesLoading extends NotesState {}

class NotesLoaded extends NotesState {
  final List<NotesEntity> notes;
  NotesLoaded(this.notes);
}

class NotesDeleted extends NotesState {}

// class GetNotesLoaded extends NotesState {
//   final List<NotesEntity> notes;
//   GetNotesLoaded(this.notes);
// }

class NotesSuccess extends NotesState {}

class NotesError extends NotesState {
  final String message;
  NotesError(this.message);
}
