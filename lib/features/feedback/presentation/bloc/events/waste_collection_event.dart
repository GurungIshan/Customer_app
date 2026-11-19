import 'package:mero_din_app/features/feedback/domain/entities/waste_collection_request_entity.dart';

abstract class WasteCollectionEvent {}

class SaveWasteCollectionEvent extends WasteCollectionEvent {
  final WasteCollectionRequestEntity request;
  final bool isCustomer;

  SaveWasteCollectionEvent({
    required this.request,
    this.isCustomer = false,
  });
}

class FilterWasteCollectionEvent extends WasteCollectionEvent {
  final String collectionDate;

  FilterWasteCollectionEvent({
    required this.collectionDate,
  });
}

class ResetWasteCollectionEvent extends WasteCollectionEvent {}