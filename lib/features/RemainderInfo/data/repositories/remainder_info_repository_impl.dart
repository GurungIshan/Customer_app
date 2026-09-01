import 'package:mero_din_app/core/errors/no_internet_exception.dart';
import 'package:mero_din_app/core/network/api_response.dart';
import 'package:mero_din_app/core/network/network_info.dart';
import 'package:mero_din_app/features/RemainderInfo/data/datasources/remainder_info_remote_datasource.dart';
import 'package:mero_din_app/features/RemainderInfo/data/models/remainder_info_model.dart';
import 'package:mero_din_app/features/RemainderInfo/domain/entities/remainder_info_entity.dart';
import 'package:mero_din_app/features/RemainderInfo/domain/repositories/remainder_info_repository.dart';

// import 'package:mero_din_app/features/RemainderInfo/domain/repositories/RemainderInfo_repository.dart';

class RemainderInfoRepositoryImpl implements RemainderInfoRepository {
  final RemainderInfoRemoteDatasource remoteDataSource;
  final NetworkInfo networkInfo;

  RemainderInfoRepositoryImpl(this.remoteDataSource, this.networkInfo);

  @override
  Future<List<RemainderInfoGroupEntity>> getRemainderInfos(
    String fromDate,
    String toDate,
    int teamInfoID,
  ) async {
    final result = await remoteDataSource.getRemainderInfo(
      fromDate,
      toDate,
      teamInfoID,
    );

    return result;
  }

  @override
  Future<void> addRemainderInfo(RemainderInfoEntity remainderInfo) async {
    final model = RemainderInfoModel(
      id: remainderInfo.id,
      phoneNo: remainderInfo.phoneNo,

      teamInfoId: remainderInfo.teamInfoId,
      description: remainderInfo.description,
      remindDate: remainderInfo.remindDate,
      remindTime: remainderInfo.remindTime,
      personName: remainderInfo.personName,
      photoLoc: remainderInfo.photoLoc,
      pdfLoc: remainderInfo.pdfLoc,
      voiceDoc: remainderInfo.voiceDoc,
    );
    await remoteDataSource.addRemainderInfo(model);
  }

  @override
  Future<ApiResponse<void>> deleteRemainderInfo(int remainderInfoId) async {
    try {
      return await remoteDataSource.deleteRemainderInfo(remainderInfoId);
    } catch (e) {
      if (!await networkInfo.isConnected) {
        throw NoInternetException();
      }
      rethrow;
    }
  }

  @override
  Future<ApiResponse<void>> updateRemainderInfo(
    RemainderInfoEntity remainderInfo,
  ) async {
    final model = RemainderInfoModel(
      id: remainderInfo.id,
      phoneNo: remainderInfo.phoneNo,

      teamInfoId: remainderInfo.teamInfoId,
      description: remainderInfo.description,
      remindDate: remainderInfo.remindDate,
      remindTime: remainderInfo.remindTime,
      personName: remainderInfo.personName,
      photoLoc: remainderInfo.photoLoc,
      pdfLoc: remainderInfo.pdfLoc,
      voiceDoc: remainderInfo.voiceDoc,
    );
    try {
      return await remoteDataSource.updateRemainderInfo(model);
    } catch (e) {
      if (!await networkInfo.isConnected) {
        throw NoInternetException();
      }
      rethrow;
    }
  }
}
