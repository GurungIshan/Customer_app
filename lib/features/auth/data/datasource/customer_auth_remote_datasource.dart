import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:mero_din_app/core/constants/api_constants.dart';
import '../models/customer_auth_model.dart';
import '../../domain/entities/customer_login_entity.dart';

abstract class CustomerAuthRemoteDataSource {
  Future<CustomerAuthModel> login(CustomerLoginEntity loginEntity);
}

class CustomerAuthRemoteDataSourceImpl implements CustomerAuthRemoteDataSource {
  final Dio dio;

  CustomerAuthRemoteDataSourceImpl({required this.dio});

  @override
  Future<CustomerAuthModel> login(CustomerLoginEntity loginEntity) async {
    final response = await dio.post(
      ApiConstants.baseUrl + ApiConstants.login,
      data: {
        "CardNo": loginEntity.cardNo,
        "MobileNo": loginEntity.mobileNo,
        "ClientID": loginEntity.clientID,
        "grant_type": loginEntity.grantType,
        "DeviceID": loginEntity.deviceID,
        "FCMToken": loginEntity.fcmToken,
      },
      options: Options(
        contentType: Headers.formUrlEncodedContentType,
        headers: {"Accept": "application/json"},
      ),
    );

    return CustomerAuthModel.fromJson(
      response.data is String ? jsonDecode(response.data) : response.data,
    );
  }
}
