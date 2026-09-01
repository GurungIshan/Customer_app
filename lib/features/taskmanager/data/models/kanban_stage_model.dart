import 'package:mero_din_app/features/taskmanager/data/models/kanban_model.dart';

class KanbanStageModel {
  final String name;
  final int taskStatusID;
  final List<KanbanTaskModel> taskList;

  KanbanStageModel({
    required this.name,
    required this.taskStatusID,
    required this.taskList,
  });

  factory KanbanStageModel.fromJson(Map<String, dynamic> json) {
    return KanbanStageModel(
      name: json['name'],
      taskStatusID: json['taskStatusID'],
      taskList: (json['taskList'] as List)
          .map((e) => KanbanTaskModel.fromJson(e))
          .toList(),
    );
  }
}