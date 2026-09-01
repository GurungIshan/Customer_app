import 'package:mero_din_app/features/notes/domain/entities/notes_entity.dart';

class NotesModel extends NotesEntity {
  NotesModel({
    required super.photoLoc,
    required super.pdfLoc,
    required super.voiceDoc,

    required super.id,
    required super.title,
    required super.description,
    required super.remainderDate,
    required super.remainderTime,
    required super.privacy,
    required super.updateKey,
    required super.recordStatus,
    required super.teamInfoId,
  });

  factory NotesModel.fromJson(Map<String, dynamic> json) {
    return NotesModel(
      id: json['id'] ?? 0,
      title: json['title'] ?? '',

      photoLoc: json['photoLoc'] ?? '',
      pdfLoc: json['pdfLoc'] ?? '',
      voiceDoc: json['voiceDoc'] ?? '',
      description: json['description'] ?? '',
      remainderDate: json['remainderDate'] ?? '',
      remainderTime: json['remainderTime'] ?? '',
      privacy: json['privacy'] ?? 0,
      updateKey: json['updateKey'] ?? '',
      recordStatus: json['recordStatus'] ?? 0,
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
      "description": description,
      "remainderDate": remainderDate,
      "remainderTime": remainderTime,
      "privacy": privacy,
      "updateKey": updateKey,
      "recordStatus": recordStatus,
      "teamInfoId": teamInfoId,
    };
  }
}
