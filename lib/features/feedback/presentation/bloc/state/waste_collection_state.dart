import 'package:mero_din_app/features/feedback/domain/entities/waste_collection_entity.dart';

class WasteCollectionState {
  final bool isSaving;
  final bool isFiltering;
  final bool isSuccess;
  final String message;
  final String? submitId;
  final List<WasteCollectionEntity> collectionList;

  const WasteCollectionState({
    this.isSaving = false,
    this.isFiltering = false,
    this.isSuccess = false,
    this.message = '',
    this.submitId,
    this.collectionList = const [],
  });

  WasteCollectionState copyWith({
    bool? isSaving,
    bool? isFiltering,
    bool? isSuccess,
    String? message,
    String? submitId,
    bool clearSubmitId = false,
    List<WasteCollectionEntity>? collectionList,
  }) {
    return WasteCollectionState(
      isSaving: isSaving ?? this.isSaving,
      isFiltering: isFiltering ?? this.isFiltering,
      isSuccess: isSuccess ?? this.isSuccess,
      message: message ?? this.message,
      submitId: clearSubmitId ? null : (submitId ?? this.submitId),
      collectionList: collectionList ?? this.collectionList,
    );
  }
}
