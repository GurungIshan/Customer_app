import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:flutter_quill/flutter_quill.dart' as quill;
import 'package:mero_din_app/features/taskmanager/domain/entities/subtask_entity.dart';
import 'package:mero_din_app/features/taskmanager/domain/entities/task_entity.dart';
// import 'package:mero_din_app/features/taskmanager/domain/entities/task_info_entity.dart';
import 'package:mero_din_app/features/taskmanager/presentation/bloc/taskmanager_bloc.dart';
import 'package:mero_din_app/features/taskmanager/presentation/bloc/taskmanager_event.dart';
import 'package:mero_din_app/features/taskmanager/presentation/bloc/taskmanager_state.dart';
import 'package:mero_din_app/features/taskmanager/presentation/pages/create_subtask.dart';
import 'package:mero_din_app/features/taskmanager/presentation/widgets/remarks_parser.dart';

class SubTaskPage extends StatelessWidget {
  final int taskInfoId;
  final TaskEntity task;

  const SubTaskPage({super.key, required this.taskInfoId, required this.task});

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: context.read<TaskmanagerBloc>()
        ..add(FetchSubTasksEvent(taskInfoId)),
      child: _SubTaskView(taskInfoId: taskInfoId, task: task),
    );
  }
}

class _SubTaskView extends StatelessWidget {
  final int taskInfoId;
  final TaskEntity task;

  const _SubTaskView({required this.taskInfoId, required this.task});

  void _openEditSheet(BuildContext context, SubTaskEntity subTask) {
    context.read<TaskmanagerBloc>().add(LoadTaskData());

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (_) => CreateSubTaskSheet(
        task: task,
        taskInfoId: taskInfoId,
        isEdit: true,
        existingSubTask: null,
      ),
    );
  }

  void _deleteSubTask(BuildContext context, int id) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Delete Sub Task"),
        content: const Text("Are you sure you want to delete this sub task?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () {
              Navigator.pop(context);
              context.read<TaskmanagerBloc>().add(
                DeleteSubTaskEvent(subTaskId: task.id, taskInfoId: taskInfoId),
              );
            },
            child: const Text("Delete"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: true,
      onPopInvoked: (didPop) {
        if (didPop) return;
        Navigator.of(context).pop();
      },
      child: Scaffold(
        appBar: AppBar(title: const Text("Sub Tasks")),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            context.read<TaskmanagerBloc>().add(LoadTaskData());

            showModalBottomSheet(
              context: context,
              isScrollControlled: true,
              backgroundColor: Colors.white,
              shape: const RoundedRectangleBorder(
                borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
              ),
              builder: (_) =>
                  CreateSubTaskSheet(task: task, taskInfoId: taskInfoId),
            );
            // Navigator.pop(context, true);
          },
          child: const Icon(Icons.add),
        ),
        body: BlocBuilder<TaskmanagerBloc, TaskManagerState>(
          builder: (context, state) {
            if (state is SubTaskLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state is SubTaskError) {
              return Center(
                child: Text(
                  state.message,
                  style: const TextStyle(color: Colors.red),
                ),
              );
            }

            if (state is SubTaskLoaded) {
              final subTasks = state.subTasks;

              if (subTasks.isEmpty) {
                return const Center(child: Text("No Sub Tasks Found"));
              }

              return RefreshIndicator(
                onRefresh: () async {
                  context.read<TaskmanagerBloc>().add(
                    FetchSubTasksEvent(taskInfoId),
                  );

                  await Future.delayed(const Duration(milliseconds: 500));
                },
                child: ListView.builder(
                  physics: const AlwaysScrollableScrollPhysics(),
                  padding: const EdgeInsets.all(12),
                  itemCount: subTasks.length,
                  itemBuilder: (context, index) {
                    final task = subTasks[index];

                    return Card(
                      elevation: 3,
                      margin: const EdgeInsets.only(bottom: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: Text(
                                    task.title,
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),

                                PopupMenuButton<String>(
                                  onSelected: (value) {
                                    if (value == "edit") {
                                      _openEditSheet(context, task);
                                    } else if (value == "delete") {
                                      _deleteSubTask(context, task.id);
                                    }
                                  },
                                  itemBuilder: (context) => [
                                    const PopupMenuItem(
                                      value: "edit",
                                      child: Row(
                                        children: [
                                          Icon(Icons.edit, size: 18),
                                          SizedBox(width: 8),
                                          Text("Edit"),
                                        ],
                                      ),
                                    ),
                                    const PopupMenuItem(
                                      value: "delete",
                                      child: Row(
                                        children: [
                                          Icon(
                                            Icons.delete,
                                            color: Colors.red,
                                            size: 18,
                                          ),
                                          SizedBox(width: 8),
                                          Text("Delete"),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),

                            const SizedBox(height: 8),

                            Row(
                              children: [
                                const Icon(Icons.flag, size: 16),
                                const SizedBox(width: 5),
                                Text("Stage: ${task.workStageName}"),
                              ],
                            ),

                            const SizedBox(height: 6),

                            _buildRemarks(task.remarks),

                            const SizedBox(height: 6),

                            Text(
                              "Employees: ${task.involvedEmployees}",
                              style: const TextStyle(color: Colors.grey),
                            ),

                            const SizedBox(height: 10),

                            if (task.fileUpload != null &&
                                task.fileUpload!.isNotEmpty)
                              ClipRRect(
                                borderRadius: BorderRadius.circular(10),
                                child: Image.network(
                                  task.fileUpload!,
                                  height: 150,
                                  width: double.infinity,
                                  fit: BoxFit.cover,
                                ),
                              ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              );
            }

            return const SizedBox();
          },
        ),
      ),
    );
  }
}

Widget _buildRemarks(String remarks) {
  if (remarks.trim().isEmpty) {
    return const Text("No remarks");
  }

  final doc = RemarksParser.tryParseQuill(remarks);
  if (doc != null) {
    final controller = quill.QuillController(
      document: doc,
      selection: const TextSelection.collapsed(offset: 0),
      readOnly: true,
    );
    return quill.QuillEditor.basic(controller: controller);
  }

  if (RemarksParser.isHtml(remarks)) {
    return Html(data: remarks);
  }

  return Text(remarks);
}
