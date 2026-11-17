import '../entities/notice_entity.dart';
import '../repositories/clean_kathmandu_repository.dart';

class GetNoticesUseCase {
  final CleanKathmanduRepository repository;

  GetNoticesUseCase(this.repository);

  Future<List<NoticeEntity>> call() {
    return repository.getNotices();
  }
}
