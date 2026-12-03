import 'package:mero_din_app/features/feedback/domain/repo/waste_collection_repository.dart';
import '../entities/waste_collection_request_entity.dart';

class SaveWasteCollectionUseCase {
  final WasteCollectionPublicRepository repository;

  SaveWasteCollectionUseCase(this.repository);

  Future<String> call(WasteCollectionRequestEntity request) {
    return repository.saveWasteCollection(request);
  }
}
