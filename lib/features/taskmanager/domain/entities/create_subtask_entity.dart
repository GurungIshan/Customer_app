class CreateSubTaskEntity {
  final int? id;
  final int taskInfoId;
  final String title;
  final int headId;
  final String involvedEmployees;
  final int workPriority;
  final int workStage;
  final String remarks;
  final String? fileUpload;

  CreateSubTaskEntity({
    this.id,
    required this.taskInfoId,
    required this.title,
    required this.headId,
    required this.involvedEmployees,
    required this.workPriority,
    required this.workStage,
    required this.remarks,
    required this.fileUpload,
  });
}