import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mero_din_app/features/feedback/domain/repo/waste_collection_repository.dart';
import 'package:mero_din_app/features/feedback/domain/usecases/filter_waste_collection_usecase.dart';
import 'package:mero_din_app/features/feedback/domain/usecases/save_waste_collection_usecase.dart';
import 'package:mero_din_app/features/feedback/presentation/bloc/events/waste_collection_event.dart';
import 'package:mero_din_app/features/feedback/presentation/bloc/state/waste_collection_state.dart';

class WasteCollectionPublicBloc
    extends Bloc<WasteCollectionEvent, WasteCollectionState> {
  final SaveWasteCollectionUseCase saveWasteCollection;
  final FilterWasteCollectionUseCase filterWasteCollection;
  final WasteCollectionPublicRepository repository;

  WasteCollectionPublicBloc({
    required this.saveWasteCollection,
    required this.filterWasteCollection,
    required this.repository,
  }) : super(const WasteCollectionState()) {
    on<SaveWasteCollectionEvent>(_onSaveWasteCollection);
    on<FilterWasteCollectionEvent>(_onFilterWasteCollection);
    on<ResetWasteCollectionEvent>(_onReset);
  }

  Future<void> _onSaveWasteCollection(
    SaveWasteCollectionEvent event,
    Emitter<WasteCollectionState> emit,
  ) async {
    emit(
      state.copyWith(
        isSaving: true,
        isSuccess: false,
        message: '',
        clearSubmitId: true,
      ),
    );

    try {
      final submitId = event.isCustomer
          ? await repository.saveWasteCollectionCustomer(event.request)
          : await saveWasteCollection(event.request);

      emit(
        state.copyWith(
          isSaving: false,
          isSuccess: true,
          message: 'Data saved successfully',
          submitId: submitId,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          isSaving: false,
          isSuccess: false,
          message: e.toString().replaceFirst('Exception: ', ''),
        ),
      );
    }
  }

Future<void> _onFilterWasteCollection(
  FilterWasteCollectionEvent event,
  Emitter<WasteCollectionState> emit,
) async {
  emit(
    state.copyWith(
      isFiltering: true,
      message: '',
    ),
  );

  try {
    final result = await filterWasteCollection(event.collectionDate);

    emit(
      state.copyWith(
        isFiltering: false,
        collectionList: result,
        message: 'Data fetched successfully',
      ),
    );
  } catch (e) {
    emit(
      state.copyWith(
        isFiltering: false,
        message: e.toString().replaceFirst('Exception: ', ''),
      ),
    );
  }
}

  void _onReset(
    ResetWasteCollectionEvent event,
    Emitter<WasteCollectionState> emit,
  ) {
    emit(const WasteCollectionState());
  }
}
