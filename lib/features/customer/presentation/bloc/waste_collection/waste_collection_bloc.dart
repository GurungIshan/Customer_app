import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mero_din_app/features/customer/domain/usecases/filter_waste_collection_requests.dart';
import 'package:mero_din_app/features/customer/domain/usecases/save_waste_collection_request.dart';

import 'waste_collection_event.dart';
import 'waste_collection_state.dart';

class WasteCollectionBloc
    extends Bloc<WasteCollectionEvent, WasteCollectionState> {
  final SaveWasteCollectionRequest saveWasteCollectionRequest;
  final FilterWasteCollectionRequests filterWasteCollectionRequests;

  WasteCollectionBloc({
    required this.saveWasteCollectionRequest,
    required this.filterWasteCollectionRequests,
  }) : super(const WasteCollectionState()) {
    on<SaveWasteCollectionEvent>(_onSaveRequest);
    on<FilterWasteCollectionEvent>(_onFilterRequests);
    on<ClearWasteCollectionEvent>(_onClear);
  }

  Future<void> _onSaveRequest(
    SaveWasteCollectionEvent event,
    Emitter<WasteCollectionState> emit,
  ) async {
    emit(
      state.copyWith(
        isLoading: true,
        clearMessages: true,
        clearSaveResult: true,
      ),
    );

    try {
      final result = await saveWasteCollectionRequest(event.request);

      if (result.success) {
        emit(
          state.copyWith(
            isLoading: false,
            saveResult: result,
            successMessage: result.message,
          ),
        );
      } else {
        emit(state.copyWith(isLoading: false, errorMessage: result.message));
      }
    } catch (e) {
      emit(state.copyWith(isLoading: false, errorMessage: e.toString()));
    }
  }

  Future<void> _onFilterRequests(
    FilterWasteCollectionEvent event,
    Emitter<WasteCollectionState> emit,
  ) async {
    emit(state.copyWith(isFilterLoading: true, clearMessages: true));

    try {
      final requests = await filterWasteCollectionRequests(
        event.collectionDate,
      );

      emit(
        state.copyWith(
          isFilterLoading: false,
          requests: requests,
          successMessage: 'Requests fetched successfully',
        ),
      );
    } catch (e) {
      emit(state.copyWith(isFilterLoading: false, errorMessage: e.toString()));
    }
  }

  void _onClear(
    ClearWasteCollectionEvent event,
    Emitter<WasteCollectionState> emit,
  ) {
    emit(const WasteCollectionState());
  }
}
