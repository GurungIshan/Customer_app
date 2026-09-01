class GetEventEntity {
  final int id;
  final String title;
  final String photoLoc;
  final String pdfLoc;
  final String voiceDoc;
  final int priority;
  final int workStatusID;
  final String workStatusName;
  final String workStatusColor;
  final String eventDate;
  final String eventTime;
  final int guestTypeID;
  final String organizerName;
  final String otherGuest;
  final String organizerContactNo;
  final String eventEndTime;
  final int eventManagerId;
  final String recomendByContactNo;
  final String customRecomend;
  final String eventManagerName;
  final String customLocation;
  final double latitude;
  final double longitude;
  final String createdByName;
  final String createdDate;
  final String createdByPhoto;
  final String lastModifiedByName;
  final String lastModifiedDate;
  final String lastModifiedPhoto;

  GetEventEntity({
    required this.id,
    required this.title,
    required this.photoLoc,
    required this.pdfLoc,
    required this.voiceDoc,
    required this.priority,
    required this.workStatusID,
    required this.workStatusName,
    required this.workStatusColor,
    required this.eventDate,
    required this.eventTime,
    required this.guestTypeID,
    required this.organizerName,
    required this.otherGuest,
    required this.organizerContactNo,
    required this.eventEndTime,
    required this.eventManagerId,
    required this.recomendByContactNo,
    required this.customRecomend,
    required this.eventManagerName,
    required this.customLocation,
    required this.latitude,
    required this.longitude,
    required this.createdByName,
    required this.createdDate,
    required this.createdByPhoto,
    required this.lastModifiedByName,
    required this.lastModifiedDate,
    required this.lastModifiedPhoto,
  });
}

class EventGroupEntity {
  final String date;
  final int callCount;
  final List<GetEventEntity> events;

  EventGroupEntity({
    required this.date,
    required this.callCount,
    required this.events,
  });
}
