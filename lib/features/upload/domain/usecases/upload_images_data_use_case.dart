import '../entities/upload_image_response.dart';
import '../repositories/upload_image_repository.dart';

class UploadImageDataUseCase {
  final UploadImageRepository repository;

  UploadImageDataUseCase(this.repository);

  Future<UploadImageResponse> call(String filePath) {
    return repository.uploadImageData(filePath);
  }
}
