class CallLogEntity {
  final int id;
  final String phoneNo;
  final String name;
  final String address;
  final String callDate;
  final String callTime;
  final int callRecieveBy;
  final String callReceivedByName;
  final String purpose;
  final String createdByName;
  final String createdDate;
  final String createdByPhoto;
  final String lastModifiedByName;
  final String lastModifiedDate;
  final String lastModifiedPhoto;
  final int teamInfoId;

  CallLogEntity({
    required this.id,
    required this.phoneNo,
    required this.name,
    required this.address,
    required this.callDate,
    required this.callTime,
    required this.callRecieveBy,
    required this.callReceivedByName,
    required this.purpose,
    required this.createdByName,
    required this.createdDate,
    required this.createdByPhoto,
    required this.lastModifiedByName,
    required this.lastModifiedDate,
    required this.lastModifiedPhoto,
    required this.teamInfoId,
  });
}

class CallLogGroupEntity {
  final String date;
  final int callCount;
  final List<CallLogEntity> callLogsInfoList;
  CallLogGroupEntity({
    required this.date,
    required this.callCount,
    required this.callLogsInfoList,
  });
}
