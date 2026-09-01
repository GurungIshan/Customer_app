abstract class UploadEvent {}

class UploadImageEvent extends UploadEvent {
  final String filePath;
  UploadImageEvent(this.filePath);
}

class UploadPdfEvent extends UploadEvent {
  final String filePath;
  UploadPdfEvent(this.filePath);
}

class UploadAudioEvent extends UploadEvent {
  final String filePath;
  UploadAudioEvent(this.filePath);
}
