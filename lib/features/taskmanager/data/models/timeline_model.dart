class TimelineResponseModel {
  final bool success;
  final String message;
  final TimelineDataModel data;

  TimelineResponseModel({
    required this.success,
    required this.message,
    required this.data,
  });

  factory TimelineResponseModel.fromJson(Map<String, dynamic> json) {
    return TimelineResponseModel(
      success: json['success'],
      message: json['message'] ?? '',
      data: TimelineDataModel.fromJson(json['data']),
    );
  }
}

class TimelineDataModel {
  final int projectId;
  final String projectTitle;
  final DateTime projectStartDate;
  final int projectDuration;
  final List<TimelineItemModel> timelineItems;

  TimelineDataModel({
    required this.projectId,
    required this.projectTitle,
    required this.projectStartDate,
    required this.projectDuration,
    required this.timelineItems,
  });

  factory TimelineDataModel.fromJson(Map<String, dynamic> json) {
    return TimelineDataModel(
      projectId: json['projectId'],
      projectTitle: json['projectTitle'],
      projectStartDate: DateTime.parse(json['projectStartDate']),
      projectDuration: json['projectDuration'],
      timelineItems: (json['timelineItems'] as List)
          .map((e) => TimelineItemModel.fromJson(e))
          .toList(),
    );
  }
}

class TimelineItemModel {
  final int id;
  final int type;
  final String title;
  final int? parentId;
  final String? parentTitle;
  final DateTime createdDate;
  final int priority;
  final int? workStage;
  final int headId;
  final String? headName;
  final String? involvedEmployees;
  final String? involvedEmployeesNames;
  final String remarks;
  final int level;

  TimelineItemModel({
    required this.id,
    required this.type,
    required this.title,
    this.parentId,
    this.parentTitle,
    required this.createdDate,
    required this.priority,
    this.workStage,
    required this.headId,
    this.headName,
    this.involvedEmployees,
    this.involvedEmployeesNames,
    required this.remarks,
    required this.level,
  });

  factory TimelineItemModel.fromJson(Map<String, dynamic> json) {
    return TimelineItemModel(
      id: json['id'],
      type: json['type'],
      title: json['title'],
      parentId: json['parentId'],
      parentTitle: json['parentTitle'],
      createdDate: DateTime.parse(json['createdDate']),
      priority: json['priority'],
      workStage: json['workStage'],
      headId: json['headId'],
      headName: json['headName'],
      involvedEmployees: json['involvedEmployees'],
      involvedEmployeesNames: json['involvedEmployeesNames'],
      remarks: json['remarks'] ?? '',
      level: json['level'],
    );
  }
}