import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mero_din_app/features/welcome_screen/domain/usecases/get_notices_usecase.dart';
import 'package:mero_din_app/features/welcome_screen/domain/usecases/get_running_notice_usecase.dart';
import 'package:mero_din_app/features/welcome_screen/domain/usecases/get_sliders_usecase.dart';
import '../events/clean_kathmandu_event.dart';
import '../states/clean_kathmandu_state.dart';

class CleanKathmanduBloc
    extends Bloc<CleanKathmanduEvent, CleanKathmanduState> {
  final GetSlidersUseCase getSlidersUseCase;
  final GetNoticesUseCase getNoticesUseCase;
  final GetRunningNoticeUseCase getRunningNoticeUseCase;

  CleanKathmanduBloc({
    required this.getSlidersUseCase,
    required this.getNoticesUseCase,
    required this.getRunningNoticeUseCase,
  }) : super(const CleanKathmanduState()) {
    on<LoadSlidersEvent>(_onLoadSliders);
    on<LoadNoticesEvent>(_onLoadNotices);
    on<LoadRunningNoticeEvent>(_onLoadRunningNotice);
  }

  Future<void> _onLoadSliders(
    LoadSlidersEvent event,
    Emitter<CleanKathmanduState> emit,
  ) async {
    emit(state.copyWith(
      sliderStatus: RequestStatus.loading,
      sliderError: '',
    ));

    try {
      final sliders = await getSlidersUseCase();

      emit(state.copyWith(
        sliders: sliders,
        sliderStatus: RequestStatus.success,
      ));
    } catch (e) {
      emit(state.copyWith(
        sliderStatus: RequestStatus.failure,
        sliderError: e.toString(),
      ));
    }
  }

  Future<void> _onLoadNotices(
    LoadNoticesEvent event,
    Emitter<CleanKathmanduState> emit,
  ) async {
    emit(state.copyWith(
      noticeStatus: RequestStatus.loading,
      noticeError: '',
    ));

    try {
      final notices = await getNoticesUseCase();

      emit(state.copyWith(
        notices: notices,
        noticeStatus: RequestStatus.success,
      ));
    } catch (e) {
      emit(state.copyWith(
        noticeStatus: RequestStatus.failure,
        noticeError: e.toString(),
      ));
    }
  }

  Future<void> _onLoadRunningNotice(
    LoadRunningNoticeEvent event,
    Emitter<CleanKathmanduState> emit,
  ) async {
    emit(state.copyWith(
      runningNoticeStatus: RequestStatus.loading,
      runningNoticeError: '',
    ));

    try {
      final notice = await getRunningNoticeUseCase();

      emit(state.copyWith(
        runningNotice: notice,
        runningNoticeStatus: RequestStatus.success,
      ));
    } catch (e) {
      emit(state.copyWith(
        runningNoticeStatus: RequestStatus.failure,
        runningNoticeError: e.toString(),
      ));
    }
  }
}
