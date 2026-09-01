class AddTaskEntity {
  final int id;
  final String title;
  final int projectHeadId;
  final String startDate;
  final int duration;
  final String remarks;
  final int priority;
  final String priorityName;

  AddTaskEntity({
    required this.id,
    required this.title,
    required this.projectHeadId,
    required this.startDate,
    required this.duration,
    required this.remarks,
    required this.priority,
    required this.priorityName,
  });
}