
import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:mero_din_app/core/constants/api_constants.dart';

import '../models/feedback_model.dart';
import '../models/save_feedback_response_model.dart';

abstract class FeedbackRemoteDataSource {
  Future<SaveFeedbackResponseModel> saveFeedback(
    FeedbackModel feedback,
  );

  Future<List<FeedbackModel>> filterFeedback({
    required String cardNo,
  });
}

class FeedbackRemoteDataSourceImpl
    implements FeedbackRemoteDataSource {
  final Dio dio;

  FeedbackRemoteDataSourceImpl({
    required this.dio,
  });

  dynamic _decodeResponse(dynamic response) {
    if (response is String) {
      return jsonDecode(response);
    }
    return response;
  }

  Future<SaveFeedbackResponseModel> _save(
    String endpoint,
    FeedbackModel feedback,
  ) async {
    final response = await dio.post(
      '${ApiConstants.baseUrl}$endpoint',
      data: feedback.toJson(),
      options: Options(
        headers: {
          'Cluster': feedback.cluster,
        },
      ),
    );

    final json = _decodeResponse(response.data)
        as Map<String, dynamic>;

    if (response.statusCode == 200) {
      return SaveFeedbackResponseModel.fromJson(json);
    }

    throw Exception(
      json['Message']?.toString() ?? 'Data not saved',
    );
  }

  @override
  Future<SaveFeedbackResponseModel> saveFeedback(
    FeedbackModel feedback,
  ) {
    return _save(
      ApiConstants.saveFeedback,
      feedback,
    );
  }


  @override
  Future<List<FeedbackModel>> filterFeedback({
    required String cardNo,
  }) async {
    final response = await dio.post(
      '${ApiConstants.baseUrl}${ApiConstants.filterCustomerFeedback}',
      data: {
        'CustomerFeedbackID': 0,
        'CardNo': cardNo,
      },
    );

    final json = _decodeResponse(response.data)
        as Map<String, dynamic>;

    if (response.statusCode != 200) {
      throw Exception('Data fetch failed');
    }

    final List<dynamic> data = json['Data'] ?? [];

    return data.map((item) {
      return FeedbackModel.fromJson(
        item as Map<String, dynamic>,
      );
    }).toList();
  }
}
