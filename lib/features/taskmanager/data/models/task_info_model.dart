class TaskInfoModel {
  final int id;
  final String cluster;
  final int projectInfoId;
  final String projectTitle;
  final String title;
  final int headId;
  final String headName;
  final String involvedEmployees;
  final String involvedEmployeeNames;
  final int priority;
  final String priorityName;
  final int workStage;
  final String workStageName;
  final String? fileUpload;
  final String remarks;

  TaskInfoModel({
    required this.id,
    required this.cluster,
    required this.projectInfoId,
    required this.projectTitle,
    required this.title,
    required this.headId,
    required this.headName,
    required this.involvedEmployees,
    required this.involvedEmployeeNames,
    required this.priority,
    required this.priorityName,
    required this.workStage,
    required this.workStageName,
    this.fileUpload,
    required this.remarks,
  });

  factory TaskInfoModel.fromJson(Map<String, dynamic> json) {
    return TaskInfoModel(
      id: _toInt(json['id']),
      cluster: json['cluster']?.toString() ?? "",
      projectInfoId: _toInt(json['projectInfoId']),
      projectTitle: json['projectTitle']?.toString() ?? "",
      title: json['title']?.toString() ?? "",
      headId: _toInt(json['headId']),
      headName: json['headName']?.toString() ?? "",
      involvedEmployees:
          json['involvedEmployees']?.toString() ?? "",
      involvedEmployeeNames:
          json['involvedEmployeeNames']?.toString() ?? "",
      priority: _toInt(json['priority']),
      priorityName: json['priorityName']?.toString() ?? "",
      workStage: _toInt(json['workStage']),
      workStageName: json['workStageName']?.toString() ?? "",
      fileUpload: json['fileUpload']?.toString(),
      remarks: json['remarks']?.toString() ?? "",
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "cluster": cluster,
      "projectInfoId": projectInfoId,
      "projectTitle": projectTitle,
      "title": title,
      "headId": headId,
      "headName": headName,
      "involvedEmployees": involvedEmployees,
      "involvedEmployeeNames": involvedEmployeeNames,
      "priority": priority,
      "priorityName": priorityName,
      "workStage": workStage,
      "workStageName": workStageName,
      "fileUpload": fileUpload,
      "remarks": remarks,
    };
  }

  static int _toInt(dynamic value) {
    if (value == null) return 0;
    if (value is int) return value;
    return int.tryParse(value.toString()) ?? 0;
  }
}