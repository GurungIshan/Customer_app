class EventEntity {
  final int id;
  final String title;
  final String photoLoc;
  final String pdfLoc;
  final String voiceDoc;
  final int priority;
  final int workStatusID;
  final String eventDate;
  final String eventTime;
  final String eventEndTime;
  final int eventManagerId;
  final String eventLocation;
  final double latitude;
  final double longitude;
  final String customLocation;
  final String customRecomend;
  final String recomendByContactNo;
  final String organizerName;
  final String organizerContactNo;

  final String otherGuest;
  final int guestTypeID;
  final int teamInfoId;

  EventEntity({
    required this.photoLoc,
    required this.pdfLoc,
    required this.voiceDoc,
    required this.priority,
    required this.workStatusID,
    required this.eventDate,
    required this.eventTime,
    required this.eventEndTime,
    required this.eventManagerId,
    required this.eventLocation,
    required this.latitude,
    required this.longitude,
    required this.customLocation,
    required this.customRecomend,
    required this.recomendByContactNo,
    required this.organizerName,
    required this.organizerContactNo,
    required this.otherGuest,
    required this.guestTypeID,
    required this.teamInfoId,
    required this.id,
    required this.title,
  });

  // factory EventEntity.fromModel(EventModel model) {
  //   return EventEntity(
  //     photoLoc: model.p,
  //     pdfLoc: '',
  //     voiceDoc: '',
  //     priority: null,
  //     workStatusID: null,
  //     eventDate: '',
  //     eventTime: '',
  //     eventEndTime: '',
  //     eventManagerId: null,
  //     eventLocation: '',
  //     latitude: null,
  //     longitude: null,
  //     customLocation: '',
  //     customRecomend: '',
  //     recomendByContactNo: '',
  //     organizerName: '',
  //     organizerContactNo: '',
  //     otherGuest: '',
  //     guestTypeID: null,
  //     teamInfoId: null,
  //     id: null,
  //     title: '',
  //   );
  // }
}
