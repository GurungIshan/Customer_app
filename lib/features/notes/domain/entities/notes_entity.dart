class NotesEntity {
  final int id;
  final String title;
  final String description;
  final String remainderDate;
  final String remainderTime;
  final int privacy;

  final String photoLoc;
  final String pdfLoc;
  final String voiceDoc;
  final String updateKey;
  final int recordStatus;
  final int teamInfoId;

  NotesEntity({
    required this.photoLoc,
    required this.pdfLoc,
    required this.voiceDoc,
    required this.description,
    required this.remainderDate,
    required this.remainderTime,
    required this.privacy,
    required this.updateKey,
    required this.recordStatus,
    required this.id,
    required this.title,
    required this.teamInfoId,
  });
}
