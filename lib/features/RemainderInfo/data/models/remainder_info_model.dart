import 'package:mero_din_app/features/RemainderInfo/domain/entities/remainder_info_entity.dart';

class RemainderInfoModel extends RemainderInfoEntity {
  RemainderInfoModel({
    required super.id,
    required super.phoneNo,

    required super.description,
    required super.remindDate,
    required super.remindTime,
    required super.personName,
    required super.photoLoc,
    required super.pdfLoc,
    required super.voiceDoc,
    required super.teamInfoId,
  });
  factory RemainderInfoModel.fromJson(Map<String, dynamic> json) {
    return RemainderInfoModel(
      id: json['id'] ?? 0,
      phoneNo: json['phoneNo'] ?? "",

      description: json['description'] ?? "",
      remindDate: json['remindDate'] ?? "",
      remindTime: json['remindTime'] ?? "",
      personName: json['personName'] ?? "",
      photoLoc: json['photoLoc'] ?? "",
      pdfLoc: json['pdfLoc'] ?? "",
      voiceDoc: json['voiceDoc'] ?? "",
      teamInfoId: json['teamInfoId'] ?? 0,
    );
  }
  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "phoneNo": phoneNo,
      "description": description,
      "remindDate": remindDate,
      "personName": personName,
      "photoLoc": photoLoc,
      "pdfLoc": pdfLoc,
      "voiceDoc": voiceDoc,
      "teamInfoId": teamInfoId,
    };
  }
}

class RemainderInfoGroupModel extends RemainderInfoGroupEntity {
  RemainderInfoGroupModel({
    required super.date,
    required super.remainderCount,
    required super.remainderInfoList,
  });
  factory RemainderInfoGroupModel.fromJson(Map<String, dynamic> json) {
    var list = json['remainderInfoList'] as List? ?? [];
    List<RemainderInfoModel> remainderInfos = list
        .map((item) => RemainderInfoModel.fromJson(item))
        .toList();

    return RemainderInfoGroupModel(
      date: json['date'] ?? "",
      remainderCount: json['remainderCount'] ?? 0,
      remainderInfoList: remainderInfos,
    );
  }
  Map<String, dynamic> toJson() {
    return {
      "date": date,
      "remainderCount": remainderCount,
      "remainderInfoList": remainderInfoList
          .map(
            (remainderInfo) => (remainderInfo as RemainderInfoModel).toJson(),
          )
          .toList(),
    };
  }
}
