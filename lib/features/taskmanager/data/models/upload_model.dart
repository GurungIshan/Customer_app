import 'package:mero_din_app/features/taskmanager/domain/entities/upload_file.dart';

class UploadedFileModel extends UploadedFileEntity {
  UploadedFileModel({required super.imagePath, required super.basePath});

  factory UploadedFileModel.fromJson(Map<String, dynamic> json) {
    return UploadedFileModel(
      imagePath: json['imagePath'] ?? '',
      basePath: json['basePath'] ?? '',
    );
  }
}
