import 'package:mero_din_app/core/network/api_response.dart';
import 'package:mero_din_app/features/RemainderInfo/domain/entities/remainder_info_entity.dart';
import 'package:mero_din_app/features/RemainderInfo/domain/repositories/remainder_info_repository.dart';

class UpdateRemainderInfoUsecase {
  final RemainderInfoRepository repository;

  UpdateRemainderInfoUsecase(this.repository);

  Future<ApiResponse> execute(RemainderInfoEntity remainderInfo) async {
    return await repository.updateRemainderInfo(remainderInfo);
  }
}
