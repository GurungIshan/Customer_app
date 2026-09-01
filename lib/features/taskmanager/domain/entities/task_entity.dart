class TaskEntity {
  final int id;
  // final int? sn;
  // final int projectInfoId;
  final String cluster;
  final int projectHeadId;
  final String title;
  final String startDate;
  final int duration;
  final String remarks;
  final int priority;
  final String? priorityName;
  final int? status;

  TaskEntity({
    required this.id,
    // this.sn,
    // required this.projectInfoId,
    required this.cluster,
    required this.projectHeadId,
    required this.title,
    required this.startDate,
    required this.duration,
    required this.remarks,
    required this.priority,
    this.priorityName,
    this.status,
  });
}
