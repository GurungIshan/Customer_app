import 'package:mero_din_app/features/event/domain/entities/get_event_entity.dart';

class GetEventModel extends GetEventEntity {
  GetEventModel({
    required super.id,
    required super.title,
    required super.photoLoc,
    required super.pdfLoc,
    required super.voiceDoc,
    required super.priority,
    required super.workStatusID,
    required super.workStatusName,
    required super.workStatusColor,
    required super.eventDate,
    required super.eventTime,
    required super.guestTypeID,
    required super.organizerName,
    required super.otherGuest,
    required super.organizerContactNo,
    required super.eventEndTime,
    required super.eventManagerId,
    required super.recomendByContactNo,
    required super.customRecomend,
    required super.eventManagerName,
    required super.customLocation,
    required super.latitude,
    required super.longitude,
    required super.createdByName,
    required super.createdDate,
    required super.createdByPhoto,
    required super.lastModifiedByName,
    required super.lastModifiedDate,
    required super.lastModifiedPhoto,
  });

  factory GetEventModel.fromJson(Map<String, dynamic> json) {
    return GetEventModel(
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      photoLoc: json['photoLoc'] ?? '',
      pdfLoc: json['pdfLoc'] ?? '',
      voiceDoc: json['voiceDoc'] ?? '',
      priority: json['priority'] ?? 0,
      workStatusID: json['workStatusID'] ?? 0,
      workStatusName: json['workStatusName'] ?? '',
      workStatusColor: json['workStatusColor'] ?? '',
      eventDate: json['eventDate'] ?? '',
      eventTime: json['eventTime'] ?? '',
      guestTypeID: json['guestTypeID'] ?? 0,
      organizerName: json['organizerName'] ?? '',
      otherGuest: json['otherGuest'] ?? '',
      organizerContactNo: json['organizerContactNo'] ?? '',
      eventEndTime: json['eventEndTime'] ?? '',
      eventManagerId: json['eventManagerId'] ?? 0,
      recomendByContactNo: json['recomendByContactNo'] ?? '',
      customRecomend: json['customRecomend'] ?? '',
      eventManagerName: json['eventManagerName'] ?? '',
      customLocation: json['customLocation'] ?? '',
      latitude: (json['latitude'] ?? 0).toDouble(),
      longitude: (json['longitude'] ?? 0).toDouble(),
      createdByName: json['createdByName'] ?? '',
      createdDate: json['createdDate'] ?? '',
      createdByPhoto: json['createdByPhoto'] ?? '',
      lastModifiedByName: json['lastModifiedByName'] ?? '',
      lastModifiedDate: json['lastModifiedDate'] ?? '',
      lastModifiedPhoto: json['lastModifiedPhoto'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "title": title,
      "photoLoc": photoLoc,
      "pdfLoc": pdfLoc,
      "voiceDoc": voiceDoc,
      "priority": priority,
      "workStatusID": workStatusID,
      "workStatusName": workStatusName,
      "workStatusColor": workStatusColor,
      "eventDate": eventDate,
      "eventTime": eventTime,
      "guestTypeID": guestTypeID,
      "organizerName": organizerName,
      "otherGuest": otherGuest,
      "organizerContactNo": organizerContactNo,
      "eventEndTime": eventEndTime,
      "eventManagerId": eventManagerId,
      "recomendByContactNo": recomendByContactNo,
      "customRecomend": customRecomend,
      "eventManagerName": eventManagerName,
      "customLocation": customLocation,
      "latitude": latitude,
      "longitude": longitude,
      "createdByName": createdByName,
      "createdDate": createdDate,
      "createdByPhoto": createdByPhoto,
      "lastModifiedByName": lastModifiedByName,
      "lastModifiedDate": lastModifiedDate,
      "lastModifiedPhoto": lastModifiedPhoto,
    };
  }
}

class EventGroupModel extends EventGroupEntity {
  EventGroupModel({
    required super.date,
    required super.callCount,
    required super.events,
  });

  factory EventGroupModel.fromJson(Map<String, dynamic> json) {
    final events =
        (json['callLogsInfoList'] as List?)
            ?.map((item) => GetEventModel.fromJson(item))
            .toList() ??
        [];
    return EventGroupModel(
      date: json['date'] ?? '',
      callCount: json['callCount'] ?? 0,
      events: events,
    );
  }
}
