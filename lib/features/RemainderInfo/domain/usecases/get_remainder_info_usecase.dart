import 'package:mero_din_app/features/RemainderInfo/domain/entities/remainder_info_entity.dart';
import 'package:mero_din_app/features/RemainderInfo/domain/repositories/remainder_info_repository.dart';

class GetRemainderInfoUseCase {
  final RemainderInfoRepository repository;

  GetRemainderInfoUseCase(this.repository);

  Future<List<RemainderInfoGroupEntity>> call(
    String fromDate,
    String toDate,
    int teamInfoID,
  ) async {
    return await repository.getRemainderInfos(fromDate, toDate, teamInfoID);
  }
}
