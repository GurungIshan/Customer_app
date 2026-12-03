import '../entities/waste_collection_entity.dart';
import '../entities/waste_collection_result_entity.dart';
import '../entities/waste_collection_filter_entity.dart';

abstract class WasteCollectionRepository {
  Future<WasteCollectionResultEntity> saveWasteCollectionRequest(
    WasteCollectionEntity request,
  );

  Future<List<WasteCollectionFilterEntity>> filterWasteCollectionRequests(
    String collectionDate,
  );
}