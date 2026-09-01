import 'package:mero_din_app/core/network/api_response.dart';
import 'package:mero_din_app/features/RemainderInfo/domain/entities/remainder_info_entity.dart';

abstract class RemainderInfoRepository {
  Future<List<RemainderInfoGroupEntity>> getRemainderInfos(
    String fromDate,
    String toDate,
    int teamInfoID,
  );
  Future<void> addRemainderInfo(RemainderInfoEntity remainderInfo);
  Future<ApiResponse<void>> deleteRemainderInfo(int remainderInfoId);
  Future<ApiResponse<void>> updateRemainderInfo(
    RemainderInfoEntity remainderInfo,
  );
}
