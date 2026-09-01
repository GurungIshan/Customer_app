class SubTaskModel {
  final int sn;
  final int id;
  final String title;
  final int taskInfoId;
  final int headId;
  final String involvedEmployees;
  final int workStage;
  final String workStageName;
  final String? fileUpload;
  final String remarks;
  final int workPriority;
  final String workPriorityName;
  final int status;

  SubTaskModel({
    required this.sn,
    required this.id,
    required this.title,
    required this.taskInfoId,
    required this.headId,
    required this.involvedEmployees,
    required this.workStage,
    required this.workStageName,
    required this.fileUpload,
    required this.remarks,
    required this.workPriority,
    required this.workPriorityName,
    required this.status,
  });

  factory SubTaskModel.fromJson(Map<String, dynamic> json) {
    return SubTaskModel(
      sn: json['sn'] ?? 0,
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      taskInfoId: json['taskInfoId'] ?? 0,
      headId: json['headId'] ?? 0,
      involvedEmployees: json['involvedEmployees'] ?? '',
      workStage: json['workStage'] ?? 0,
      workStageName: json['workStageName'] ?? '',
      fileUpload: json['fileUpload'],
      remarks: json['remarks'] ?? '',
      workPriority: json['workPriority'] ?? 0,
      workPriorityName: json['workPriorityName'] ?? '',
      status: json['status'] ?? 0,
    );
  }
}