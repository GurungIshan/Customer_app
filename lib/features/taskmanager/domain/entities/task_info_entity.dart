class TaskInfoEntity {
  final int id;
  final String title;
  final int projectInfoId;
  final int headId;
  final String involvedEmployees;
  final String involvedEmployeeNames;
  final int workStage;
  final String workStageName;
  final int priority;
  final String priorityName;
  final String remarks;
  final String? fileUpload;
  // final int status;

  TaskInfoEntity({
    required this.id,
    required this.title,
    required this.projectInfoId,
    required this.headId,
    required this.involvedEmployees,
    required this.involvedEmployeeNames,
    required this.workStage,
    required this.workStageName,
    required this.priority,
    required this.priorityName,
    required this.remarks,
    this.fileUpload,
    // required this.status,
  });
}

