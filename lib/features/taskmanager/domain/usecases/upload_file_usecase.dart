import 'dart:io';
import '../repositories/task_repository.dart';

class UploadFileUseCase {
  final TaskRepository repository;

  UploadFileUseCase(this.repository);

  Future<String?> call(File file) {
    return repository.uploadFile(file);
  }
}