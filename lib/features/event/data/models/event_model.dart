import 'package:mero_din_app/features/event/domain/entities/event_entity.dart';

class EventModel extends EventEntity {
  EventModel({
    required super.photoLoc,
    required super.pdfLoc,
    required super.voiceDoc,
    required super.priority,
    required super.workStatusID,
    required super.eventDate,
    required super.eventTime,
    required super.eventEndTime,
    required super.eventManagerId,
    required super.eventLocation,
    required super.latitude,
    required super.longitude,
    required super.customLocation,
    required super.customRecomend,
    required super.recomendByContactNo,
    required super.organizerName,
    required super.organizerContactNo,
    required super.otherGuest,
    required super.guestTypeID,
    required super.teamInfoId,
    required super.id,
    required super.title,
  });

  factory EventModel.fromJson(Map<String, dynamic> json) {
    return EventModel(
      id: json['id'] ?? 0,
      title: json['title'] ?? '',

      priority: json['priority'] ?? 0,

      photoLoc: json['photoLoc'] ?? '',
      pdfLoc: json['pdfLoc'] ?? '',
      voiceDoc: json['voiceDoc'] ?? '',
      workStatusID: json['workStatusID'] ?? 0,
      eventDate: json['eventDate'] ?? '',
      eventTime: json['eventTime'] ?? '',
      eventEndTime: json['eventEndTime'] ?? '',
      eventManagerId: json['eventManagerId'] ?? 0,
      eventLocation: json['eventLocation'] ?? '',
      latitude: json['latitude'] ?? 0,
      longitude: json['longitude'] ?? 0,
      customLocation: json['customLocation'] ?? '',
      customRecomend: json['customRecomend'] ?? '',
      recomendByContactNo: json['recomendByContactNo'] ?? '',
      organizerName: json['organizerName'] ?? '',
      organizerContactNo: json['organizerContactNo'] ?? '',
      otherGuest: json['otherGuest'] ?? '',
      guestTypeID: json['guestTypeID'] ?? 0,
      teamInfoId: json['teamInfoId'] ?? 0,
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
      "eventDate": eventDate,
      "eventTime": eventTime,
      "eventEndTime": eventEndTime,
      "eventManagerId": eventManagerId,
      "eventLocation": eventLocation,
      "latitude": latitude,
      "longitude": longitude,
      "customLocation": customLocation,
      "customRecomend": customRecomend,
      "recomendByContactNo": recomendByContactNo,
      "organizerName": organizerName,
      "organizerContactNo": organizerContactNo,
      "otherGuest": otherGuest,
      "guestTypeID": guestTypeID,
      "teamInfoId": teamInfoId,
    };
  }
}
