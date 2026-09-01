import 'package:mero_din_app/core/constants/api_constants.dart';

class ActivityModel {
  final int activityInfoId;
  final String title;
  final String description;
  final String validFrom;
  final String validTo;
  final String thumbnailPic;
  final String coverPic;
  final int orderKey;
  final int status;

  ActivityModel({
    required this.activityInfoId,
    required this.title,
    required this.description,
    required this.validFrom,
    required this.validTo,
    required this.thumbnailPic,
    required this.coverPic,
    required this.orderKey,
    required this.status,
  });

  factory ActivityModel.fromJson(Map<String, dynamic> json) {
    return ActivityModel(
      activityInfoId: json['activityInfoID'] ?? 0,
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      validFrom: json['validFrom'] ?? '',
      validTo: json['validTo'] ?? '',
      thumbnailPic: json['thumbnailPic'] ?? '',
      coverPic: json['coverPic'] ?? '',
      orderKey: json['orderKey'] ?? 0,
      status: json['status'] ?? 0,
    );
  }

  String get coverPicUrl {
    if (coverPic.isEmpty) return '';

    return "${ApiConstants.baseUrl}/$coverPic";
  }

  String get thumbnailPicUrl {
    if (thumbnailPic.isEmpty) return '';

    return "${ApiConstants.baseUrl}/$thumbnailPic";
  }
}
