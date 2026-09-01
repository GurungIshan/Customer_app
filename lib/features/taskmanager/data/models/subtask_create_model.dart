class SubTaskCreateModel {
  final int id;
  final int taskInfoId;
  final String title;
  final int headId;
  final String involvedEmployees;
  final int workPriority;
  final int workStage;
  final String remarks;
  final String? fileUpload;

  SubTaskCreateModel({
    required this.id,
    required this.taskInfoId,
    required this.title,
    required this.headId,
    required this.involvedEmployees,
    required this.workPriority,
    required this.workStage,
    required this.remarks,
    required this.fileUpload,
  });

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "taskInfoId": taskInfoId,
      "title": title,
      "headId": headId,
      "involvedEmployees": involvedEmployees,
      "workPriority": workPriority,
      "workStage": workStage,
      "remarks": remarks,
      "fileUpload": fileUpload,
    };
  }
}