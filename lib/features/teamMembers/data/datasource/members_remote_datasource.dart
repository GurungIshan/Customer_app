// data/datasources/member_remote_datasource.dart
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import '../models/member_model.dart';
import 'package:mero_din_app/core/services/auth_service.dart';
import 'package:mero_din_app/core/constants/api_constants.dart';

abstract class MemberRemoteDataSource {
  Future<List<MemberModel>> getMembers(int teamId);
}

class MemberRemoteDataSourceImpl implements MemberRemoteDataSource {
  final Dio dio;
  final AuthService authService;

  MemberRemoteDataSourceImpl(this.dio, this.authService);

  @override
  Future<List<MemberModel>> getMembers(int teamId) async {
    try {
      final token = authService.token ?? '';
      final response = await dio.get(
        '${ApiConstants.baseUrl}${ApiConstants.getMembers}?teamId=$teamId',
        options: Options(
          headers: {
            'Content-Type': 'application/json',
            'Authorization': 'Bearer $token',
          },
        ),
      );

      if (response.statusCode == 200) {
        final List<dynamic> dataList = response.data['data'];
        return dataList.map((e) => MemberModel.fromJson(e)).toList();
      } else {
        throw Exception(
          'Failed to load members (Status: ${response.statusCode})',
        );
      }
    } on DioException catch (dioError) {
      debugPrint('Dio error: ${dioError.message}');
      if (dioError.response != null) {
        debugPrint('Response data: ${dioError.response?.data}');
        debugPrint('Status code: ${dioError.response?.statusCode}');
      }
      throw Exception('Failed to load members: ${dioError.message}');
    } catch (e) {
      debugPrint('Unexpected error: $e');
      throw Exception('Failed to load members: $e');
    }
  }
}
