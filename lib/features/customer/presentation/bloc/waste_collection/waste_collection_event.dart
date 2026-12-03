import 'package:mero_din_app/features/customer/domain/entities/waste_collection_entity.dart';

abstract class WasteCollectionEvent {}

class SaveWasteCollectionEvent extends WasteCollectionEvent {
  final WasteCollectionEntity request;

  SaveWasteCollectionEvent(this.request);
}

class FilterWasteCollectionEvent extends WasteCollectionEvent {
  final String collectionDate;

  FilterWasteCollectionEvent(this.collectionDate);
}

class ClearWasteCollectionEvent extends WasteCollectionEvent {}
