import 'package:mero_din_app/core/errors/no_internet_exception.dart';
import 'package:mero_din_app/core/network/api_response.dart';
import 'package:mero_din_app/core/network/network_info.dart';
import 'package:mero_din_app/features/meeting/domain/repositories/meeting_repository.dart';
import 'package:mero_din_app/features/meeting/data/datasources/meeting_remote_datasource.dart';
import 'package:mero_din_app/features/meeting/data/models/meeting_model.dart';
import 'package:mero_din_app/features/meeting/domain/entities/meeting_entity.dart';
// import 'package:mero_din_app/features/meeting/domain/repositories/meeting_repository.dart';

class MeetingRepositoryImpl implements MeetingsRepository {
  final MeetingRemoteDatasource remoteDataSource;
  final NetworkInfo networkInfo;

  MeetingRepositoryImpl(this.remoteDataSource, this.networkInfo);

  @override
  Future<List<MeetingGroupEntity>> getMeetings(
    String fromDate,
    String toDate,
    int teamInfoID,
  ) async {
    final result = await remoteDataSource.getMeeting(
      fromDate,
      toDate,
      teamInfoID,
    );

    return result;
  }

  @override
  Future<void> addMeeting(MeetingEntity meeting) async {
    final model = MeetingModel(
      id: meeting.id,
      meetingTitle: meeting.meetingTitle,
      photo: meeting.photo,
      pdf: meeting.pdf,
      voiceDoc: meeting.voiceDoc,
      workStatusID: meeting.workStatusID,
      workStatusName: meeting.workStatusName,
      workStatusColor: meeting.workStatusColor,
      meetingDate: meeting.meetingDate,
      startTime: meeting.startTime,
      endTime: meeting.endTime,
      companyName: meeting.companyName,
      meetingType: meeting.meetingType,
      meetingTypeName: meeting.meetingTypeName,
      locationName: meeting.locationName,
      locationID: meeting.locationID,
      moduleID: meeting.moduleID,
      moduleName: meeting.moduleName,
      offMeetingPurpose: meeting.offMeetingPurpose,
      organizerName: meeting.organizerName,
      remarks: meeting.remarks,
      customLocation: meeting.customLocation,
      customRecomend: meeting.customRecomend,
      recomendByContactNo: meeting.recomendByContactNo,
      longitude: meeting.longitude,
      latitude: meeting.latitude,
      personName: meeting.personName,
      personEmail: meeting.personEmail,
      personPhone: meeting.personPhone,
      personAddress: meeting.personAddress,
      personDesignation: meeting.personDesignation,
      noOfPersons: meeting.noOfPersons,
      recommendedBy: meeting.recommendedBy,
      recommendedByNamee: meeting.recommendedByNamee,
      recommendedByAddress: meeting.recommendedByAddress,
      recommendedByPhone: meeting.recommendedByPhone,
      createdByName: meeting.createdByName,
      createdDate: meeting.createdDate,
      createdByPhoto: meeting.createdByPhoto,
      lastModifiedByName: meeting.lastModifiedByName,
      lastModifiedDate: meeting.lastModifiedDate,
      lastModifiedPhoto: meeting.lastModifiedPhoto,
      teamInfoId: meeting.teamInfoId,
    );
    await remoteDataSource.addMeeting(model);
  }

  @override
  Future<ApiResponse<void>> deleteMeeting(int meetingId) async {
    try {
      return await remoteDataSource.deleteMeeting(meetingId);
    } catch (e) {
      if (!await networkInfo.isConnected) {
        throw NoInternetException();
      }
      rethrow;
    }
  }

  @override
  Future<ApiResponse<void>> updateMeeting(MeetingEntity meeting) async {
    final model = MeetingModel(
      id: meeting.id,
      meetingTitle: meeting.meetingTitle,
      photo: meeting.photo,
      pdf: meeting.pdf,
      voiceDoc: meeting.voiceDoc,
      workStatusID: meeting.workStatusID,
      workStatusName: meeting.workStatusName,
      workStatusColor: meeting.workStatusColor,
      meetingDate: meeting.meetingDate,
      startTime: meeting.startTime,
      endTime: meeting.endTime,
      companyName: meeting.companyName,
      meetingType: meeting.meetingType,
      meetingTypeName: meeting.meetingTypeName,
      locationName: meeting.locationName,
      locationID: meeting.locationID,
      moduleID: meeting.moduleID,
      moduleName: meeting.moduleName,
      offMeetingPurpose: meeting.offMeetingPurpose,
      organizerName: meeting.organizerName,
      remarks: meeting.remarks,
      customLocation: meeting.customLocation,
      customRecomend: meeting.customRecomend,
      recomendByContactNo: meeting.recomendByContactNo,
      longitude: meeting.longitude,
      latitude: meeting.latitude,
      personName: meeting.personName,
      personEmail: meeting.personEmail,
      personPhone: meeting.personPhone,
      personAddress: meeting.personAddress,
      personDesignation: meeting.personDesignation,
      noOfPersons: meeting.noOfPersons,
      recommendedBy: meeting.recommendedBy,
      recommendedByNamee: meeting.recommendedByNamee,
      recommendedByAddress: meeting.recommendedByAddress,
      recommendedByPhone: meeting.recommendedByPhone,
      createdByName: meeting.createdByName,
      createdDate: meeting.createdDate,
      createdByPhoto: meeting.createdByPhoto,
      lastModifiedByName: meeting.lastModifiedByName,
      lastModifiedDate: meeting.lastModifiedDate,
      lastModifiedPhoto: meeting.lastModifiedPhoto,
      teamInfoId: meeting.teamInfoId,
    );
    try {
      return await remoteDataSource.updateMeeting(model);
    } catch (e) {
      if (!await networkInfo.isConnected) {
        throw NoInternetException();
      }
      rethrow;
    }
  }
}
