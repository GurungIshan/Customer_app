import 'package:mero_din_app/core/errors/no_internet_exception.dart';
import 'package:mero_din_app/core/network/api_response.dart';
import 'package:mero_din_app/core/network/network_info.dart';
import 'package:mero_din_app/features/notes/data/datasources/notes_remote_datasource.dart';
import 'package:mero_din_app/features/notes/data/models/notes_model.dart';
import 'package:mero_din_app/features/notes/domain/entities/notes_entity.dart';
import 'package:mero_din_app/features/notes/domain/repositories/notes_repository.dart';

class NotesRepositoryImpl implements NotesRepository {
  final NotesRemoteDatasource remoteDataSource;
  final NetworkInfo networkInfo;

  NotesRepositoryImpl(this.remoteDataSource, this.networkInfo);

  @override
  Future<List<NotesEntity>> getNotes(
    // String fromDate,
    // String toDate,
    int teamInfoID,
  ) async {
    final result = await remoteDataSource.getNotes(
      // fromDate,
      // toDate,
      teamInfoID,
    );

    return result;
  }

  @override
  Future<ApiResponse<void>> addNotes(NotesEntity notes) async {
    final model = NotesModel(
      id: notes.id,
      title: notes.title,

      photoLoc: notes.photoLoc,
      pdfLoc: notes.pdfLoc,
      voiceDoc: notes.voiceDoc,
      description: notes.description,
      remainderDate: notes.remainderDate,
      remainderTime: notes.remainderTime,
      privacy: notes.privacy,
      updateKey: notes.updateKey,
      recordStatus: notes.recordStatus,
      teamInfoId: notes.teamInfoId,
    );
    return await remoteDataSource.addNotes(model);
  }

  @override
  Future<ApiResponse<void>> deleteNotes(int notesId) async {
    try {
      return await remoteDataSource.deleteNotes(notesId);
    } catch (e) {
      if (!await networkInfo.isConnected) {
        throw NoInternetException();
      }
      rethrow;
    }
  }

  @override
  Future<ApiResponse<void>> updateNotes(NotesEntity notes) async {
    final model = NotesModel(
      id: notes.id,
      title: notes.title,

      photoLoc: notes.photoLoc,
      pdfLoc: notes.photoLoc,
      voiceDoc: notes.voiceDoc,
      description: notes.description,
      remainderDate: notes.remainderDate,
      remainderTime: notes.remainderTime,
      privacy: notes.privacy,
      updateKey: notes.updateKey,
      recordStatus: notes.recordStatus,
      teamInfoId: notes.teamInfoId,
    );
    try {
      return await remoteDataSource.updateNotes(model);
    } catch (e) {
      if (!await networkInfo.isConnected) {
        throw NoInternetException();
      }
      rethrow;
    }
  }
}
