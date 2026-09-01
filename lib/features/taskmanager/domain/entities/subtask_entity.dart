class SubTaskEntity {
  final int id;
  final String title;
  final int taskInfoId;
  final String workStageName;
  final String workPriorityName;
  final String remarks;
  final String? fileUpload;
  final String involvedEmployees;

  SubTaskEntity({
    required this.id,
    required this.title,
    required this.taskInfoId,
    required this.workStageName,
    required this.workPriorityName,
    required this.remarks,
    required this.fileUpload,
    required this.involvedEmployees,
  });
}