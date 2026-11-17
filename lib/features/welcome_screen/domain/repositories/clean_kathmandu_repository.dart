import '../entities/slider_entity.dart';
import '../entities/notice_entity.dart';
import '../entities/running_notice_entity.dart';

abstract class CleanKathmanduRepository {
  Future<List<SliderEntity>> getSliders();

  Future<List<NoticeEntity>> getNotices();

  Future<RunningNoticeEntity> getRunningNotice();
}
