import 'package:mero_din_app/features/feedback/data/datasource/waste_collection_remote_datasource.dart';
import 'package:mero_din_app/features/feedback/domain/repo/waste_collection_repository.dart';

import '../../domain/entities/waste_collection_entity.dart';
import '../../domain/entities/waste_collection_request_entity.dart';
import '../models/waste_collection_request_model.dart';

class WasteCollectionPublicRepositoryImpl
    implements WasteCollectionPublicRepository {
  final WasteCollectionPublicRemoteDataSource remoteDataSource;

  WasteCollectionPublicRepositoryImpl({
    required this.remoteDataSource,
  });

  @override
  Future<String> saveWasteCollection(
    WasteCollectionRequestEntity request,
  ) async {
    final model = WasteCollectionRequestModel.fromEntity(request);

    final response = await remoteDataSource.saveWasteCollection(model);

    return response.submitNo ?? '';
  }

  @override
  Future<String> saveWasteCollectionCustomer(
    WasteCollectionRequestEntity request,
  ) async {
    final model = WasteCollectionRequestModel.fromEntity(request);

    final response =
        await remoteDataSource.saveWasteCollectionCustomer(model);

    return response.submitNo ?? '';
  }

  @override
  Future<List<WasteCollectionEntity>> filterWasteCollection(
    String collectionDate,
  ) async {
    final response =
        await remoteDataSource.filterWasteCollection(collectionDate);

    return response.data;
  }
}