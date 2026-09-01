import 'package:dio/dio.dart';
import '../../../../core/constants/api_constants.dart';
import '../../domain/entities/upload_image_response.dart';

abstract class UploadImageRemoteDataSource {
  Future<UploadImageResponse> uploadImage(String filePath);
}

class UploadImageRemoteDataSourceImpl implements UploadImageRemoteDataSource {
  final Dio dio;

  UploadImageRemoteDataSourceImpl(this.dio);

  @override
  Future<UploadImageResponse> uploadImage(String filePath) async {
    final file = await MultipartFile.fromFile(
      filePath,
      filename: filePath.split('/').last,
      contentType: DioMediaType('File', 'jpeg'),
    );
    final formData = FormData.fromMap({
      'file': file,
    });

    final response = await dio.post(
      '${ApiConstants.baseUrl}/api/upload',
      data: formData,
      options: Options(
        headers: {
          'Content-Type': 'multipart/form-data',
        },
      ),
    );
    return UploadImageResponse.fromJson(response.data);
  }
}
