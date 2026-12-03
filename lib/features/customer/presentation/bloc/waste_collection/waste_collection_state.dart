import 'package:mero_din_app/features/customer/domain/entities/waste_collection_filter_entity.dart';
import 'package:mero_din_app/features/customer/domain/entities/waste_collection_result_entity.dart';

class WasteCollectionState {
  final bool isLoading;
  final bool isFilterLoading;

  final WasteCollectionResultEntity? saveResult;

  final List<WasteCollectionFilterEntity> requests;

  final String? errorMessage;

  final String? successMessage;

  const WasteCollectionState({
    this.isLoading = false,
    this.isFilterLoading = false,
    this.saveResult,
    this.requests = const [],
    this.errorMessage,
    this.successMessage,
  });

  WasteCollectionState copyWith({
    bool? isLoading,
    bool? isFilterLoading,
    WasteCollectionResultEntity? saveResult,
    List<WasteCollectionFilterEntity>? requests,
    String? errorMessage,
    String? successMessage,
    bool clearSaveResult = false,
    bool clearMessages = false,
  }) {
    return WasteCollectionState(
      isLoading: isLoading ?? this.isLoading,
      isFilterLoading: isFilterLoading ?? this.isFilterLoading,
      saveResult: clearSaveResult ? null : saveResult ?? this.saveResult,
      requests: requests ?? this.requests,
      errorMessage: clearMessages ? null : errorMessage ?? this.errorMessage,
      successMessage: clearMessages
          ? null
          : successMessage ?? this.successMessage,
    );
  }
}
