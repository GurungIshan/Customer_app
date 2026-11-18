
import '../../../domain/entities/slider_entity.dart';
import '../../../domain/entities/notice_entity.dart';
import '../../../domain/entities/running_notice_entity.dart';

enum RequestStatus {
  initial,
  loading,
  success,
  failure,
}

class CleanKathmanduState {
  final List<SliderEntity> sliders;
  final List<NoticeEntity> notices;
  final RunningNoticeEntity? runningNotice;

  final RequestStatus sliderStatus;
  final RequestStatus noticeStatus;
  final RequestStatus runningNoticeStatus;

  final String sliderError;
  final String noticeError;
  final String runningNoticeError;

  const CleanKathmanduState({
    this.sliders = const [],
    this.notices = const [],
    this.runningNotice,
    this.sliderStatus = RequestStatus.initial,
    this.noticeStatus = RequestStatus.initial,
    this.runningNoticeStatus = RequestStatus.initial,
    this.sliderError = '',
    this.noticeError = '',
    this.runningNoticeError = '',
  });

  CleanKathmanduState copyWith({
    List<SliderEntity>? sliders,
    List<NoticeEntity>? notices,
    RunningNoticeEntity? runningNotice,
    RequestStatus? sliderStatus,
    RequestStatus? noticeStatus,
    RequestStatus? runningNoticeStatus,
    String? sliderError,
    String? noticeError,
    String? runningNoticeError,
  }) {
    return CleanKathmanduState(
      sliders: sliders ?? this.sliders,
      notices: notices ?? this.notices,
      runningNotice: runningNotice ?? this.runningNotice,
      sliderStatus: sliderStatus ?? this.sliderStatus,
      noticeStatus: noticeStatus ?? this.noticeStatus,
      runningNoticeStatus:
          runningNoticeStatus ?? this.runningNoticeStatus,
      sliderError: sliderError ?? this.sliderError,
      noticeError: noticeError ?? this.noticeError,
      runningNoticeError:
          runningNoticeError ?? this.runningNoticeError,
    );
  }
}
