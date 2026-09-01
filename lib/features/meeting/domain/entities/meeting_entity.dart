class MeetingEntity {
  final int id;
  final String meetingTitle;
  final String photo;
  final String pdf;
  final String voiceDoc;
  final int workStatusID;
  final String workStatusName;
  final String workStatusColor;
  final String meetingDate;
  final String startTime;
  final String endTime;
  final String companyName;
  final int meetingType;
  final String meetingTypeName;
  final String locationName;
  final int locationID;
  final int moduleID;
  final String moduleName;
  final String offMeetingPurpose;
  final String organizerName;
  final String remarks;
  final String customLocation;
  final String customRecomend;
  final String recomendByContactNo;
  final double longitude;
  final double latitude;
  final String personName;
  final String personEmail;
  final String personPhone;
  final String personAddress;
  final String personDesignation;
  final int noOfPersons;
  final int recommendedBy;
  final String recommendedByNamee;
  final String recommendedByAddress;
  final String recommendedByPhone;
  final String createdByName;
  final String createdDate;
  final String createdByPhoto;
  final String lastModifiedByName;
  final String lastModifiedDate;
  final String lastModifiedPhoto;
  final int teamInfoId;

  MeetingEntity({
    required this.id,
    required this.meetingTitle,
    required this.photo,
    required this.pdf,
    required this.voiceDoc,
    required this.workStatusID,
    required this.workStatusName,
    required this.workStatusColor,
    required this.meetingDate,
    required this.startTime,
    required this.endTime,
    required this.companyName,
    required this.meetingType,
    required this.meetingTypeName,
    required this.locationName,
    required this.locationID,
    required this.moduleID,
    required this.moduleName,
    required this.offMeetingPurpose,
    required this.organizerName,
    required this.remarks,
    required this.customLocation,
    required this.customRecomend,
    required this.recomendByContactNo,
    required this.longitude,
    required this.latitude,
    required this.personName,
    required this.personEmail,
    required this.personPhone,
    required this.personAddress,
    required this.personDesignation,
    required this.noOfPersons,
    required this.recommendedBy,
    required this.recommendedByNamee,
    required this.recommendedByAddress,
    required this.recommendedByPhone,
    required this.createdByName,
    required this.createdDate,
    required this.createdByPhoto,
    required this.lastModifiedByName,
    required this.lastModifiedDate,
    required this.lastModifiedPhoto,
    required this.teamInfoId,
  });
}

class MeetingGroupEntity {
  final String date;
  final int meetingCount;
  final List<MeetingEntity> meetingInfoList;

  MeetingGroupEntity({
    required this.date,
    required this.meetingCount,
    required this.meetingInfoList,
  });
}
