import '../../domain/entities/activity_entity.dart';

class ActivityModel extends ActivityEntity {
  const ActivityModel({
    required super.activityInfoId,
    required super.title,
    required super.description,
    required super.validFrom,
    required super.validTo,
    required super.thumbnailPicUrl,
    required super.coverPicUrl,
    required super.orderKey,
    required super.status,
  });

  factory ActivityModel.fromJson(
    Map<String, dynamic> json, {
    required String imageBaseUrl,
  }) {
    final thumbnailPic = json['thumbnailPic']?.toString() ?? '';
    final coverPic = json['coverPic']?.toString() ?? '';

    return ActivityModel(
      activityInfoId: json['activityInfoID'] ?? 0,
      title: json['title']?.toString() ?? '',
      description: json['description']?.toString() ?? '',
      validFrom: json['validFrom']?.toString() ?? '',
      validTo: json['validTo']?.toString() ?? '',
      thumbnailPicUrl: _buildImageUrl(
        imageBaseUrl,
        thumbnailPic,
      ),
      coverPicUrl: _buildImageUrl(
        imageBaseUrl,
        coverPic,
      ),
      orderKey: json['orderKey'] ?? 0,
      status: json['status'] ?? 0,
    );
  }

  static String _buildImageUrl(String baseUrl, String path) {
    if (path.isEmpty) return '';

    if (path.startsWith('http://') || path.startsWith('https://')) {
      return path;
    }

    return '${baseUrl.replaceFirst(RegExp(r'/$'), '')}/${path.replaceFirst(RegExp(r'^/'), '')}';
  }
}