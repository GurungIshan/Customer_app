import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:mero_din_app/core/constants/api_constants.dart';

import '../models/waste_collection_request_model.dart';
import '../models/waste_collection_response_model.dart';
import '../models/filter_waste_collection_response_model.dart'
    hide WasteCollectionResponseModel;

abstract class WasteCollectionPublicRemoteDataSource {
  Future<WasteCollectionResponseModel> saveWasteCollection(
    WasteCollectionRequestModel request,
  );

  Future<WasteCollectionResponseModel> saveWasteCollectionCustomer(
    WasteCollectionRequestModel request,
  );

  Future<FilterWasteCollectionResponseModel> filterWasteCollection(
    String collectionDate,
  );
}

class WasteCollectionPublicRemoteDataSourceImpl
    implements WasteCollectionPublicRemoteDataSource {
  final Dio dio;

  WasteCollectionPublicRemoteDataSourceImpl({required this.dio});

  Future<WasteCollectionResponseModel> _saveRequest(
    String endpoint,
    WasteCollectionRequestModel request,
  ) async {
    final response = await dio.post(
      endpoint,
      data: request.toJson(),
      options: Options(
        headers: {
          'Accept': 'application/json',
          'Content-Type': 'application/json',
          'x-clientcode': request.cluster,
        },
      ),
    );

    if (response.statusCode == 200) {
      final result = WasteCollectionResponseModel.fromJson(
        response.data is String ? jsonDecode(response.data) : response.data,
      );

      if (result.success != true) {
        throw Exception(result.message ?? 'Data not saved');
      }

      return result;
    }

    throw Exception('Data not saved');
  }

  @override
  Future<WasteCollectionResponseModel> saveWasteCollection(
    WasteCollectionRequestModel request,
  ) {
    return _saveRequest(
      ApiConstants.baseUrl + ApiConstants.saveRequestWasteCollectionPublic,
      request,
    );
  }

  @override
  Future<WasteCollectionResponseModel> saveWasteCollectionCustomer(
    WasteCollectionRequestModel request,
  ) {
    return _saveRequest(
      ApiConstants.baseUrl + ApiConstants.saveRequestWasteCollection,
      request,
    );
  }

  @override
  Future<FilterWasteCollectionResponseModel> filterWasteCollection(
    String collectionDate,
  ) async {
    final response = await dio.post(
      ApiConstants.baseUrl + ApiConstants.filterWasteRequestCollection,
      data: {"CollectionDate": collectionDate},
      options: Options(
        headers: {
          'Accept': 'application/json',
          'Content-Type': 'application/json',
        },
      ),
    );

    if (response.statusCode == 200) {
      return FilterWasteCollectionResponseModel.fromJson(
        response.data is String ? jsonDecode(response.data) : response.data,
      );
    }

    throw Exception('Data fetch failed');
  }
}
