import 'package:mero_din_app/features/upload/domain/entities/upload_image_response.dart';

import '../../domain/repositories/upload_image_repository.dart';
import '../datasources/upload_images_remote_datasource.dart';

class UploadImageRepositoryImpl implements UploadImageRepository {
  final UploadImageRemoteDataSource remoteDataSource;

  UploadImageRepositoryImpl(this.remoteDataSource);

  @override
  Future<UploadImageResponse> uploadImageData(String filePath) {
    return remoteDataSource.uploadImage(filePath);
  }
}
