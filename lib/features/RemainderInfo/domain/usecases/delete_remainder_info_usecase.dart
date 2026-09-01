import 'package:mero_din_app/core/network/api_response.dart';
import 'package:mero_din_app/features/RemainderInfo/domain/repositories/remainder_info_repository.dart';

class DeleteRemainderInfoUsecase {
  final RemainderInfoRepository repository;

  DeleteRemainderInfoUsecase(this.repository);

  Future<ApiResponse> execute(int remainderInfoID) async {
    return await repository.deleteRemainderInfo(remainderInfoID);
  }
}
