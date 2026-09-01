class AddSubTaskModel {
  final int id;
  final int projectInfoId;
  final String title;
  final int headId;
  final String involvedEmployees;
  final int priority;
  final int workStage;
  final String remarks;
  final String fileUpload;

  AddSubTaskModel({
    this.id = 0,
    required this.projectInfoId,
    required this.title,
    required this.headId,
    required this.involvedEmployees,
    required this.priority,
    required this.workStage,
    required this.remarks,
    required this.fileUpload,
  });

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "projectInfoId": projectInfoId,
      "title": title,
      "headId": headId,
      "involvedEmployees": involvedEmployees,
      "priority": priority,
      "workStage": workStage,
      "remarks": remarks,
      "fileUpload": fileUpload,
    };
  }
}
