import 'package:mero_din_app/features/RemainderInfo/domain/entities/remainder_info_entity.dart';
import 'package:mero_din_app/features/RemainderInfo/domain/repositories/remainder_info_repository.dart';

class AddRemainderInfoUseCase {
  final RemainderInfoRepository repository;

  AddRemainderInfoUseCase(this.repository);

  Future<void> call(RemainderInfoEntity remainderInfo) async {
    await repository.addRemainderInfo(remainderInfo);
  }
}
