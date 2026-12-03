import 'package:mero_din_app/features/customer/domain/repo/waste_collection_repository.dart';

import '../entities/waste_collection_filter_entity.dart';

class FilterWasteCollectionRequests {
  final WasteCollectionRepository repository;

  FilterWasteCollectionRequests(this.repository);

  Future<List<WasteCollectionFilterEntity>> call(
    String collectionDate,
  ) {
    return repository.filterWasteCollectionRequests(collectionDate);
  }
}