class TaskModel {
  final int id;
  final String cluster;
  final String title;
  final int projectHeadId;
  final String projectHeadName;
  final String startDate;
  final String startDateNep;
  final int duration;
  final String remarks;
  final int priority;
  final String priorityName;

  TaskModel({
    required this.id,
    required this.cluster,
    required this.title,
    required this.projectHeadId,
    required this.projectHeadName,
    required this.startDate,
    required this.startDateNep,
    required this.duration,
    required this.remarks,
    required this.priority,
    required this.priorityName,
  });

  factory TaskModel.fromJson(Map<String, dynamic> json) {
    return TaskModel(
      id: json['id'] ?? 0,
      cluster: json['cluster'] ?? '',
      title: json['title'] ?? '',
      projectHeadId: json['projectHeadId'] ?? 0,
      projectHeadName: json['projectHeadName'] ?? '',
      startDate: json['startDate'] ?? '',
      startDateNep: json['startDateNep'] ?? '',
      duration: json['duration'] ?? 0,
      remarks: json['remarks'] ?? '',
      priority: json['priority'] ?? 0,
      priorityName: json['priorityName'] ?? '',
    );
  }
}