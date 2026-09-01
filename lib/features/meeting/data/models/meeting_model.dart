import 'package:mero_din_app/features/meeting/domain/entities/meeting_entity.dart';

class MeetingModel extends MeetingEntity {
  MeetingModel({
    required super.id,
    required super.meetingTitle,
    required super.photo,
    required super.pdf,
    required super.voiceDoc,
    required super.workStatusID,
    required super.workStatusName,
    required super.workStatusColor,
    required super.meetingDate,
    required super.startTime,
    required super.endTime,
    required super.companyName,
    required super.meetingType,
    required super.meetingTypeName,
    required super.locationName,
    required super.locationID,
    required super.moduleID,
    required super.moduleName,
    required super.offMeetingPurpose,
    required super.organizerName,
    required super.remarks,
    required super.customLocation,
    required super.customRecomend,
    required super.recomendByContactNo,
    required super.longitude,
    required super.latitude,
    required super.personName,
    required super.personEmail,
    required super.personPhone,
    required super.personAddress,
    required super.personDesignation,
    required super.noOfPersons,
    required super.recommendedBy,
    required super.recommendedByNamee,
    required super.recommendedByAddress,
    required super.recommendedByPhone,
    required super.createdByName,
    required super.createdDate,
    required super.createdByPhoto,
    required super.lastModifiedByName,
    required super.lastModifiedDate,
    required super.lastModifiedPhoto,
    required super.teamInfoId,
  });

  factory MeetingModel.fromJson(Map<String, dynamic> json) {
    return MeetingModel(
      id: json['id'] ?? 0,
      meetingTitle: json['meetingTitle'] ?? '',
      photo: json['photo'] ?? '',
      pdf: json['pdf'] ?? '',
      voiceDoc: json['voiceDoc'] ?? '',
      workStatusID: json['workStatusID'] ?? 0,
      workStatusName: json['workStatusName'] ?? '',
      workStatusColor: json['workStatusColor'] ?? '',
      meetingDate: json['meetingDate'] ?? '',
      startTime: json['startTime'] ?? '',
      endTime: json['endTime'] ?? '',
      companyName: json['companyName'] ?? '',
      meetingType: json['meetingType'] ?? 0,
      meetingTypeName: json['meetingTypeName'] ?? '',
      locationName: json['locationName'] ?? '',
      locationID: json['locationID'] ?? 0,
      moduleID: json['moduleID'] ?? 0,
      moduleName: json['moduleName'] ?? '',
      offMeetingPurpose: json['offMeetingPurpose'] ?? '',
      organizerName: json['organizerName'] ?? '',
      remarks: json['remarks'] ?? '',
      customLocation: json['customLocation'] ?? '',
      customRecomend: json['customRecomend'] ?? '',
      recomendByContactNo: json['recomendByContactNo'] ?? '',
      longitude: (json['longitude'] ?? 0).toDouble(),
      latitude: (json['latitude'] ?? 0).toDouble(),
      personName: json['personName'] ?? '',
      personEmail: json['personEmail'] ?? '',
      personPhone: json['personPhone'] ?? '',
      personAddress: json['personAddress'] ?? '',
      personDesignation: json['personDesignation'] ?? '',
      noOfPersons: json['no_of_Persons'] ?? 0,
      recommendedBy: json['recommendedBy'] ?? 0,
      recommendedByNamee: json['recommendedByNamee'] ?? '',
      recommendedByAddress: json['recommendedByAddress'] ?? '',
      recommendedByPhone: json['recommendedByPhone'] ?? '',
      createdByName: json['createdByName'] ?? '',
      createdDate: json['createdDate'] ?? '',
      createdByPhoto: json['createdByPhoto'] ?? '',
      lastModifiedByName: json['lastModifiedByName'] ?? '',
      lastModifiedDate: json['lastModifiedDate'] ?? '',
      lastModifiedPhoto: json['lastModifiedPhoto'] ?? '',
      teamInfoId: json['teamInfoId'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'meetingTitle': meetingTitle,
      'photo': photo,
      'pdf': pdf,
      'voiceDoc': voiceDoc,
      'workStatusID': workStatusID,
      'workStatusName': workStatusName,
      'workStatusColor': workStatusColor,
      'meetingDate': meetingDate,
      'startTime': startTime,
      'endTime': endTime,
      'companyName': companyName,
      'meetingType': meetingType,
      'meetingTypeName': meetingTypeName,
      'locationName': locationName,
      'locationID': locationID,
      'moduleID': moduleID,
      'moduleName': moduleName,
      'offMeetingPurpose': offMeetingPurpose,
      'organizerName': organizerName,
      'remarks': remarks,
      'customLocation': customLocation,
      'customRecomend': customRecomend,
      'recomendByContactNo': recomendByContactNo,
      'longitude': longitude,
      'latitude': latitude,
      'personName': personName,
      'personEmail': personEmail,
      'personPhone': personPhone,
      'personAddress': personAddress,
      'personDesignation': personDesignation,
      'no_of_Persons': noOfPersons,
      'recommendedBy': recommendedBy,
      'recommendedByNamee': recommendedByNamee,
      'recommendedByAddress': recommendedByAddress,
      'recommendedByPhone': recommendedByPhone,
      'createdByName': createdByName,
      'createdDate': createdDate,
      'createdByPhoto': createdByPhoto,
      'lastModifiedByName': lastModifiedByName,
      'lastModifiedDate': lastModifiedDate,
      'lastModifiedPhoto': lastModifiedPhoto,
      'teamInfoId': teamInfoId,
    };
  }
}

class MeetingGroupModel extends MeetingGroupEntity {
  MeetingGroupModel({
    required super.date,
    required super.meetingCount,
    required super.meetingInfoList,
  });

  factory MeetingGroupModel.fromJson(Map<String, dynamic> json) {
    var list = json['meetingInfoList'] as List? ?? [];
    List<MeetingModel> meetings = list
        .map((item) => MeetingModel.fromJson(item))
        .toList();

    return MeetingGroupModel(
      date: json['date'] ?? '',
      meetingCount: json['meetingCount'] ?? 0,
      meetingInfoList: meetings,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'date': date,
      'meetingCount': meetingCount,
      'meetingInfoList': meetingInfoList
          .map((meeting) => (meeting as MeetingModel).toJson())
          .toList(),
    };
  }
}
