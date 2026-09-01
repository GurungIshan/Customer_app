import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mero_din_app/features/notes/domain/usecases/add_notes_usecase.dart';
import 'package:mero_din_app/features/notes/domain/usecases/delete_notes_usecase.dart';
import 'package:mero_din_app/features/notes/domain/usecases/get_notes_usecase.dart';
import 'package:mero_din_app/features/notes/domain/usecases/update_notes_usecase.dart';
import 'package:mero_din_app/features/notes/presentation/bloc/notes_event.dart';
import 'package:mero_din_app/features/notes/presentation/bloc/notes_state.dart';

class NotesBloc extends Bloc<NotesEvent, NotesState> {
  final GetNotesUseCase getNotess;
  final AddNotesUseCase addNotes;
  final DeleteNotesUsecase deleteNotes;
  final UpdateNotesUsecase updateNotes;

  NotesBloc(this.getNotess, this.addNotes, this.deleteNotes, this.updateNotes)
    : super(NotesInitial()) {
    on<LoadNotes>((state, emit) async {
      emit(NotesLoading());
      try {
        final notes = await getNotess(
          // Notes.fromDate,
          // Notes.toDate,
          state.teamInfoID,
        );
        emit(NotesLoaded(notes));
      } catch (e) {
        emit(NotesError(e.toString()));
      }
    });

    on<AddNewNotes>((state, emit) async {
      try {
        final response = await addNotes(state.notes);
        if (response.success) {
          final notes = await getNotess(state.notes.teamInfoId);
          if (notes.isNotEmpty) {
            emit(NotesLoaded(notes));
          } else {
            emit(NotesError("Error fetching notes"));
          }
        } else {
          emit(NotesError(response.message));
        }

        // emit(NotesSuccess());
      } catch (e) {
        emit(NotesError(e.toString()));
      }
    });
    on<DeleteNotes>((notes, emit) async {
      emit(NotesLoading());
      try {
        final response = await deleteNotes.execute(notes.notesID);
        if (response.success) {
          emit(NotesDeleted());
        } else {
          emit(NotesError(response.message));
        }
      } catch (e) {
        emit(NotesError(e.toString()));
      }
    });
    on<UpdateNotes>((state, emit) async {
      emit(NotesLoading());
      try {
        final response = await updateNotes.execute(state.notesEntity);
        if (response.success) {
          final notes = await getNotess(state.notesEntity.teamInfoId);
          if (notes.isNotEmpty) {
            emit(NotesLoaded(notes));
          } else {
            emit(NotesError("Error fetching notes"));
          }
        } else {
          emit(NotesError(response.message));
        }
      } catch (e) {
        emit(NotesError(e.toString()));
      }
    });
  }
}
