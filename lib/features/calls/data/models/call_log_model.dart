import 'package:mero_din_app/features/calls/domain/entities/call_log_entity.dart';

class CallLogModel extends CallLogEntity {
  CallLogModel({
    required super.id,
    required super.phoneNo,
    required super.name,
    required super.address,
    required super.callDate,
    required super.callTime,
    required super.callRecieveBy,
    required super.callReceivedByName,
    required super.purpose,
    required super.createdByName,
    required super.createdDate,
    required super.createdByPhoto,
    required super.lastModifiedByName,
    required super.lastModifiedDate,
    required super.lastModifiedPhoto,
    required super.teamInfoId,
  });
  factory CallLogModel.fromJson(Map<String, dynamic> json) {
    return CallLogModel(
      id: json['id'] ?? 0,
      phoneNo: json['phoneNo'] ?? "",
      name: json['name'] ?? "",
      address: json['address'] ?? "",
      callDate: json['callDate'] ?? "",
      callTime: json['callTime'] ?? "",
      callRecieveBy: json['callReceiveBy'] ?? 0,
      callReceivedByName: json['callReceiveByName'] ?? "",
      purpose: json['purpose'] ?? "",
      createdByName: json['createdByName'] ?? "",
      createdDate: json['createdDate'] ?? "",
      createdByPhoto: json['createdByPhoto'] ?? "",
      lastModifiedByName: json['lastModifiedByName'] ?? "",
      lastModifiedDate: json['lastModifiedDate'] ?? "",
      lastModifiedPhoto: json['lastModifiedPhoto'] ?? "",
      teamInfoId: json['teamInfoId'] ?? 0,
    );
  }
  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "phoneNo": phoneNo,
      "name": name,
      "address": address,
      "callDate": callDate,
      "callTime": callTime,
      "callRecieveBy": callRecieveBy,
      "callReceivedByName": callReceivedByName,
      "purpose": purpose,
      "createdByName": createdByName,
      "createdDate": createdDate,
      "createdByPhoto": createdByPhoto,
      "lastModifiedByName": lastModifiedByName,
      "lastModifiedDate": lastModifiedDate,
      "lastModifiedPhoto": lastModifiedPhoto,
      "teamInfoId": teamInfoId,
    };
  }
}

class CallLogGroupModel extends CallLogGroupEntity {
  CallLogGroupModel({
    required super.date,
    required super.callCount,
    required super.callLogsInfoList,
  });
  factory CallLogGroupModel.fromJson(Map<String, dynamic> json) {
    var list = json['callLogsInfoList'] as List? ?? [];
    List<CallLogModel> callLogs = list
        .map((item) => CallLogModel.fromJson(item))
        .toList();

    return CallLogGroupModel(
      date: json['date'] ?? "",
      callCount: json['callCount'] ?? 0,
      callLogsInfoList: callLogs,
    );
  }
  Map<String, dynamic> toJson() {
    return {
      "date": date,
      "callCount": callCount,
      "callLogsInfoList": callLogsInfoList
          .map((callLog) => (callLog as CallLogModel).toJson())
          .toList(),
    };
  }
}
