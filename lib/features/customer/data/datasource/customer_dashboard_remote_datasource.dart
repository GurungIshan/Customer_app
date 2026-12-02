import 'package:dio/dio.dart';
import 'package:mero_din_app/core/constants/api_constants.dart';

import '../models/customer_model.dart';
import '../models/company_model.dart' hide CustomerModel;
import '../models/notice_model.dart';
import '../models/customer_feedback_model.dart';
import '../models/waste_request_model.dart';

abstract class CustomerDashboardRemoteDataSource {
  Future<CustomerModel> getCustomerInfo();

  Future<CompanyModel> getCompanyInfo();

  Future<List<NoticeModel>> getNotices();

  Future<List<CustomerFeedbackModel>> getCustomerFeedback();

  Future<List<WasteRequestModel>> getWasteRequests();
}

class CustomerDashboardRemoteDataSourceImpl
    implements CustomerDashboardRemoteDataSource {
  final Dio dio;

  CustomerDashboardRemoteDataSourceImpl({required this.dio});

  Future<Response<dynamic>> _get(String endpoint) {
    return dio.get('${ApiConstants.baseUrl}$endpoint');
  }

  @override
  Future<CustomerModel> getCustomerInfo() async {
    final response = await _get(ApiConstants.customerInfo);

    final data = response.data['Data'];

    if (data == null) {
      throw Exception('Customer information not found');
    }

    return CustomerModel.fromJson(data);
  }

  @override
  Future<CompanyModel> getCompanyInfo() async {
    final response = await _get(ApiConstants.customerCompanyInfo);

    final data = response.data;

    if (data is List && data.isNotEmpty) {
      return CompanyModel.fromJson(data.first);
    }

    if (data is Map<String, dynamic>) {
      if (data['Data'] is Map<String, dynamic>) {
        return CompanyModel.fromJson(data['Data']);
      }

      return CompanyModel.fromJson(data);
    }

    throw Exception('Company information not found');
  }

  @override
  Future<List<NoticeModel>> getNotices() async {
    final response = await dio.post(
      '${ApiConstants.baseUrl}${ApiConstants.filterNotice}',
      data: {
        'NoticeInfoID': 0,
        'Title': '',
        'Description': '',
        'ValidFrom': '',
        'ValidTo': '',
        'OrderKey': 0,
        'Status': 0,
      },
    );

    final data = response.data['Data'];

    if (data is! List) return [];

    return data
        .map((item) => NoticeModel.fromJson(item))
        .toList();
  }

  @override
  Future<List<CustomerFeedbackModel>> getCustomerFeedback() async {
    final response = await dio.post(
      '${ApiConstants.baseUrl}${ApiConstants.filterCustomerFeedback}',
      data: {'CustomerFeedbackID': 0},
    );

    final data = response.data['Data'];

    if (data is! List) return [];

    return data
        .map((item) => CustomerFeedbackModel.fromJson(item))
        .toList();
  }

  @override
  Future<List<WasteRequestModel>> getWasteRequests() async {
    final response = await dio.post(
      '${ApiConstants.baseUrl}${ApiConstants.filterWasteRequestCollection}',
      data: {'CollectionDate': ''},
    );

    final data = response.data['Data'];

    if (data is! List) return [];

    return data
        .map((item) => WasteRequestModel.fromJson(item))
        .toList();
  }
}