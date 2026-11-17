import '../../domain/entities/slider_entity.dart';
import '../../domain/entities/notice_entity.dart';
import '../../domain/entities/running_notice_entity.dart';

import '../../domain/repositories/clean_kathmandu_repository.dart';

import '../datasources/clean_kathmandu_remote_datasource.dart';

class CleanKathmanduRepositoryImpl implements CleanKathmanduRepository {
  final CleanKathmanduRemoteDataSource remoteDataSource;

  CleanKathmanduRepositoryImpl({
    required this.remoteDataSource,
  });

  @override
  Future<List<SliderEntity>> getSliders() async {
    return await remoteDataSource.getSliders();
  }

  @override
  Future<List<NoticeEntity>> getNotices() async {
    return await remoteDataSource.getNotices();
  }

  @override
  Future<RunningNoticeEntity> getRunningNotice() async {
    return await remoteDataSource.getRunningNotice();
  }
}
