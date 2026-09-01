// features/upload/presentation/bloc/upload_state.dart
import 'package:mero_din_app/features/upload/domain/entities/upload_image_response.dart';

abstract class UploadState {}

class UploadInitial extends UploadState {}

class UploadLoading extends UploadState {}

class UploadImageSuccess extends UploadState {
  final UploadImageResponse response;
  UploadImageSuccess(this.response);
}

class UploadPdfSuccess extends UploadState {
  final UploadImageResponse response;
  UploadPdfSuccess(this.response);
}

class UploadAudioSuccess extends UploadState {
  final UploadImageResponse response;
  UploadAudioSuccess(this.response);
}

class UploadFailure extends UploadState {
  final String error;
  UploadFailure(this.error);
}

class UploadNoInternet extends UploadState {
  final String message;

  UploadNoInternet(this.message);
}
