import 'package:dio/dio.dart';
import 'package:mero_din_app/core/constants/api_constants.dart';

abstract class FeedbackPublicRemoteDataSource {
  Future<Response> savePublicFeedback(
    Map<String, dynamic> data,
    String cluster,
  );

  Future<Response> getCustomerFeedback(String cardNo);
}

class FeedbackPublicRemoteDataSourceImpl implements FeedbackPublicRemoteDataSource {
  final Dio dio;

  FeedbackPublicRemoteDataSourceImpl({required this.dio});

  @override
  Future<Response> savePublicFeedback(
    Map<String, dynamic> data,
    String cluster,
  ) async {
    return await dio.post(
      ApiConstants.baseUrl + ApiConstants.saveFeedbackPublic,
      data: data,
      options: Options(
        headers: {
          "Accept": "*/*",
          "Content-Type": "application/json",
          "x-clientcode": cluster,
        },
      ),
    );
  }

  @override
  Future<Response> getCustomerFeedback(String cardNo) async {
    return await dio.post(
      ApiConstants.baseUrl + ApiConstants.filterCustomerFeedback,
      data: {"CustomerFeedbackID": 0, "CardNo": cardNo},
      options: Options(
        headers: {"Accept": "*/*", "Content-Type": "application/json"},
      ),
    );
  }
}
