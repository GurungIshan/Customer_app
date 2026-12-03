import 'package:mero_din_app/features/customer/domain/repo/waste_collection_repository.dart';
import '../entities/waste_collection_entity.dart';
import '../entities/waste_collection_result_entity.dart';

class SaveWasteCollectionRequest {
  final WasteCollectionRepository repository;

  SaveWasteCollectionRequest(this.repository);

  Future<WasteCollectionResultEntity> call(
    WasteCollectionEntity request,
  ) {
    return repository.saveWasteCollectionRequest(request);
  }
}