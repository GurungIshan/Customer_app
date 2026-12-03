import '../entities/waste_collection_request_entity.dart';
import '../entities/waste_collection_entity.dart';

abstract class WasteCollectionPublicRepository {
  Future<String> saveWasteCollection(
    WasteCollectionRequestEntity request,
  );

  Future<String> saveWasteCollectionCustomer(
    WasteCollectionRequestEntity request,
  );

  Future<List<WasteCollectionEntity>> filterWasteCollection(
    String collectionDate,
  );
}