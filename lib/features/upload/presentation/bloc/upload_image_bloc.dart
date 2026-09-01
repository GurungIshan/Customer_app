// features/upload/presentation/bloc/upload_bloc.dart
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mero_din_app/core/errors/no_internet_exception.dart';
import 'package:mero_din_app/features/upload/domain/repositories/upload_image_repository.dart';
import 'package:mero_din_app/features/upload/presentation/bloc/upload_image_event.dart';
import 'package:mero_din_app/features/upload/presentation/bloc/upload_image_state.dart';

class UploadBloc extends Bloc<UploadEvent, UploadState> {
  final UploadImageRepository repository;

  UploadBloc(this.repository) : super(UploadInitial()) {
    on<UploadImageEvent>((event, emit) async {
      emit(UploadLoading());
      try {
        final response = await repository.uploadImageData(event.filePath);
        emit(UploadImageSuccess(response));
      } on NoInternetException catch (_) {
        emit(UploadNoInternet("No Internet Connection"));
      } catch (e) {
        emit(UploadFailure(e.toString()));
      }
    });
    on<UploadPdfEvent>((event, emit) async {
      emit(UploadLoading());
      try {
        final response = await repository.uploadImageData(event.filePath);
        emit(UploadPdfSuccess(response));
      } on NoInternetException catch (_) {
        emit(UploadNoInternet("No Internet Connection"));
      } catch (e) {
        emit(UploadFailure(e.toString()));
      }
    });
    on<UploadAudioEvent>((event, emit) async {
      emit(UploadLoading());
      try {
        final response = await repository.uploadImageData(event.filePath);
        emit(UploadAudioSuccess(response));
      } on NoInternetException catch (_) {
        emit(UploadNoInternet("No Internet Connection"));
      } catch (e) {
        emit(UploadFailure(e.toString()));
      }
    });
  }
}
