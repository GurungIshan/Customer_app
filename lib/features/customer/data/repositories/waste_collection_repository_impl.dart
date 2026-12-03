import 'package:mero_din_app/features/customer/data/datasource/waste_collection_remote_datasource.dart';
import 'package:mero_din_app/features/customer/data/models/waste_collection_model/waste_collection_request_model.dart';
import 'package:mero_din_app/features/customer/domain/repo/waste_collection_repository.dart';
import '../../domain/entities/waste_collection_entity.dart';
import '../../domain/entities/waste_collection_result_entity.dart';
import '../../domain/entities/waste_collection_filter_entity.dart';

class WasteCollectionRepositoryImpl
    implements WasteCollectionRepository {
  final WasteCollectionRemoteDataSource remoteDataSource;

  WasteCollectionRepositoryImpl({
    required this.remoteDataSource,
  });

  @override
  Future<WasteCollectionResultEntity> saveWasteCollectionRequest(
    WasteCollectionEntity request,
  ) async {
    final model = WasteCollectionRequestModel.fromEntity(request);

    final response =
        await remoteDataSource.saveWasteCollectionRequest(
      model,
      request.cluster,
    );

    return response.toEntity();
  }

  @override
  Future<List<WasteCollectionFilterEntity>>
      filterWasteCollectionRequests(
    String collectionDate,
  ) async {
    final response =
        await remoteDataSource.filterWasteCollectionRequests(
      collectionDate,
    );

    return response.map((item) => item.toEntity()).toList();
  }
}