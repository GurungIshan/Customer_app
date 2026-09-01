import '../entities/upload_image_response.dart';

abstract class UploadImageRepository {
  Future<UploadImageResponse> uploadImageData(String filePath);
}
