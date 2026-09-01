class AddTaskModel {
  final int id;
  final String title;
  final int projectHeadId;
  final String startDate; // string in API
  final int duration;
  final String remarks;
  final int priority;
  final String? priorityName;
  final int status;
  final int sn;

  AddTaskModel({
    required this.id,
    required this.title,
    required this.projectHeadId,
    required this.startDate,
    required this.duration,
    required this.remarks,
    required this.priority,
    this.priorityName,
    required this.status,
    required this.sn,
  });

  factory AddTaskModel.fromJson(Map<String, dynamic> json) {
    return AddTaskModel(
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      projectHeadId: json['projectHeadId'] ?? 0,
      startDate: json['startDate'] ?? '',
      duration: json['duration'] ?? 0,
      remarks: json['remarks'] ?? '',
      priority: json['priority'],
      priorityName: json['priorityName'],
      status: json['status'] ?? 0,
      sn: json['sn'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "title": title,
      "projectHeadId": projectHeadId,
      "startDate": startDate,
      "duration": duration,
      "remarks": remarks,
      "priority": priority,
      "priorityName": priorityName,
      "status": status,
      "sn": sn,
    };
  }
}
