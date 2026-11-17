
import '../entities/running_notice_entity.dart';
import '../repositories/clean_kathmandu_repository.dart';

class GetRunningNoticeUseCase {
  final CleanKathmanduRepository repository;

  GetRunningNoticeUseCase(this.repository);

  Future<RunningNoticeEntity> call() {
    return repository.getRunningNotice();
  }
}
