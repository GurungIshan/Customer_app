import 'package:dio/dio.dart';
import 'package:mero_din_app/core/constants/api_constants.dart';
import 'package:mero_din_app/features/customer/data/models/waste_collection_model/waste_collection_filter_model.dart';
import 'package:mero_din_app/features/customer/data/models/waste_collection_model/waste_collection_request_model.dart';
import 'package:mero_din_app/features/customer/data/models/waste_collection_model/waste_collection_response_model.dart';

abstract class WasteCollectionRemoteDataSource {
  Future<WasteCollectionResponseModel> saveWasteCollectionRequest(
    WasteCollectionRequestModel request,
    String cluster,
  );

  Future<List<WasteCollectionFilterModel>> filterWasteCollectionRequests(
    String collectionDate,
  );
}

class WasteCollectionRemoteDataSourceImpl
    implements WasteCollectionRemoteDataSource {
  final Dio dio;

  WasteCollectionRemoteDataSourceImpl({required this.dio});

  @override
  Future<WasteCollectionResponseModel> saveWasteCollectionRequest(
    WasteCollectionRequestModel request,
    String cluster,
  ) async {
    final response = await dio.post(
      ApiConstants.baseUrl + ApiConstants.saveRequestWasteCollection,
      data: request.toJson(),
      options: Options(headers: {'clientCode': cluster}),
    );

    return WasteCollectionResponseModel.fromJson(
      Map<String, dynamic>.from(response.data),
    );
  }

  @override
  Future<List<WasteCollectionFilterModel>> filterWasteCollectionRequests(
    String collectionDate,
  ) async {
    final response = await dio.post(
      ApiConstants.baseUrl + ApiConstants.filterWasteRequestCollection,
      data: {'CollectionDate': collectionDate},
    );

    final json = Map<String, dynamic>.from(response.data);

    final List<dynamic> data = json['Data'] ?? [];

    return data
        .map(
          (item) => WasteCollectionFilterModel.fromJson(
            Map<String, dynamic>.from(item),
          ),
        )
        .toList();
  }
}
