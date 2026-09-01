import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mero_din_app/features/holidays/domain/usecases/standard_date_usecase.dart';
import 'package:mero_din_app/features/holidays/presentation/bloc/standard_date_event.dart';
import 'package:mero_din_app/features/holidays/presentation/bloc/standard_date_state.dart';

class StandardDateBloc extends Bloc<StandardDateEvent, StandardDateState> {
  final GetStandardDatesUseCase getStandardDatesUseCase;
  final GetCachedStandardDatesUseCase getLocalUseCase;

  StandardDateBloc(this.getStandardDatesUseCase, this.getLocalUseCase)
    : super(StandardDateInitial()) {
    on<FetchStandardDates>((event, emit) async {
      emit(StandardDateLoading());
      try {
        final dates = await getStandardDatesUseCase();
        emit(StandardDateLoaded(dates));
      } catch (e) {
        emit(StandardDateError(e.toString()));
      }
    });
    on<LoadLocalStandardDatesEvent>((event, emit) async {
      emit(StandardDateLoading());
      try {
        final localDates = await getLocalUseCase();

        if (localDates.isNotEmpty) {
          emit(StandardDateLoaded(localDates));
        } else {
          final remoteDates = await getStandardDatesUseCase();

          emit(StandardDateLoaded(remoteDates));
        }
      } catch (e) {
        emit(StandardDateError('Failed to load local dates: $e'));
      }
    });
  }
}
