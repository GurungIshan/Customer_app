class KanbanResponseModel {
  final List<KanbanColumnModel> columns;

  KanbanResponseModel({required this.columns});

  factory KanbanResponseModel.fromJson(List<dynamic> json) {
    return KanbanResponseModel(
      columns: json
          .map((e) => KanbanColumnModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }
}

class KanbanColumnModel {
  final String name;
  final int taskStatusID;
  final List<KanbanTaskModel> taskList;

  KanbanColumnModel({
    required this.name,
    required this.taskStatusID,
    required this.taskList,
  });

  factory KanbanColumnModel.fromJson(Map<String, dynamic> json) {
    return KanbanColumnModel(
      name: json['name'] ?? '',
      taskStatusID: json['taskStatusID'] ?? 0,

      taskList:
          (json['taskList'] as List?)
              ?.map((e) => KanbanTaskModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
    );
  }
}

class KanbanTaskModel {
  final int id;
  final int projectInfoId;
  final String title;
  final int headId;
  final String? involvedEmployeesNames;
  final int priority;
  final String priorityName;
  final int workStage;
  final String workStageName;
  final String remarks;
  final String? fileUpload;

  KanbanTaskModel({
    required this.id,
    required this.projectInfoId,
    required this.title,
    required this.headId,
    this.involvedEmployeesNames,
    required this.priority,
    required this.priorityName,
    required this.workStage,
    required this.workStageName,
    required this.remarks,
    this.fileUpload,
  });

  factory KanbanTaskModel.fromJson(Map<String, dynamic> json) {
    return KanbanTaskModel(
      id: json['id'] ?? 0,
      projectInfoId: json['projectInfoId'] ?? 0,
      title: json['title'] ?? '',
      headId: json['headId'] ?? 0,
      involvedEmployeesNames: json['involvedEmployeesNames'],
      priority: json['priority'] ?? 0,
      priorityName: json['priorityName'] ?? '',
      workStage: json['workStage'] ?? 0,
      workStageName: json['workStageName'] ?? '',
      remarks: json['remarks'] ?? '',
      fileUpload: json['fileUpload'],
    );
  }
}
