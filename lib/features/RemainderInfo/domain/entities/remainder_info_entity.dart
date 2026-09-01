class RemainderInfoEntity {
  final int id;
  final String phoneNo;
  final String description;
  final String remindDate;
  final String remindTime;

  final String personName;
  final String photoLoc;
  final String pdfLoc;
  final String voiceDoc;

  final int? teamInfoId;

  RemainderInfoEntity({
    required this.id,
    required this.phoneNo,
    required this.description,
    required this.remindDate,
    required this.remindTime,
    required this.personName,
    required this.photoLoc,
    required this.pdfLoc,
    required this.voiceDoc,
    required this.teamInfoId,
  });
}

class RemainderInfoGroupEntity {
  final String date;
  final int remainderCount;
  final List<RemainderInfoEntity> remainderInfoList;
  RemainderInfoGroupEntity({
    required this.date,
    required this.remainderCount,
    required this.remainderInfoList,
  });
}
