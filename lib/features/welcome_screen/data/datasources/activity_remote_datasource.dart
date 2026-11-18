import 'package:dio/dio.dart';

import '../models/activity_model.dart';

abstract class ActivityRemoteDataSource {
  Future<List<ActivityModel>> getActivities();
}

class ActivityRemoteDataSourceImpl
    implements ActivityRemoteDataSource {
  final Dio dio;
  final String activityUrl;
  final String imageBaseUrl;

  ActivityRemoteDataSourceImpl({
    required this.dio,
    required this.activityUrl,
    required this.imageBaseUrl,
  });

  @override
  Future<List<ActivityModel>> getActivities() async {
    try {
      final payload = {
        "model": {
          "draw": 0,
          "start": 1,
          "length": 50,
          "search": {
            "value": "",
            "regex": "",
          }
        },
        "param": {
          "activityInfoID": 0,
          "title": "",
          "description": "",
          "validFrom": "",
          "validTo": "",
          "orderKey": 0,
          "status": 0,
          "coverPic": "",
          "thumbnailPic": "",
          "createdDate": "",
          "clientCode": "c7"
        }
      };

      final response = await dio.post(
        activityUrl,
        data: payload,
        options: Options(
          headers: {
            'Content-Type': 'application/json',
          },
        ),
      );

      final responseData = response.data is String
          ? response.data
          : response.data;

      final data = responseData['data'] as List<dynamic>? ?? [];

      return data.map((item) {
        return ActivityModel.fromJson(
          Map<String, dynamic>.from(item),
          imageBaseUrl: imageBaseUrl,
        );
      }).toList();
    } on DioException catch (e) {
      throw Exception(
        e.response?.data?.toString() ??
            e.message ??
            'Failed to load activities',
      );
    } catch (e) {
      throw Exception('Failed to load activities: $e');
    }
  }
}