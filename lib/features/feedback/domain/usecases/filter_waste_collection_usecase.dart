import 'package:mero_din_app/features/feedback/domain/repo/waste_collection_repository.dart';
import '../entities/waste_collection_entity.dart';

class FilterWasteCollectionUseCase {
  final WasteCollectionPublicRepository repository;

  FilterWasteCollectionUseCase(this.repository);

  Future<List<WasteCollectionEntity>> call(String collectionDate) {
    return repository.filterWasteCollection(collectionDate);
  }
}
