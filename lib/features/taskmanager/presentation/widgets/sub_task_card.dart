import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:flutter_quill/flutter_quill.dart' as quill;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mero_din_app/features/taskmanager/domain/entities/task_entity.dart';

import 'package:mero_din_app/features/taskmanager/domain/entities/task_info_entity.dart';
import 'package:mero_din_app/features/taskmanager/presentation/bloc/taskmanager_bloc.dart';
import 'package:mero_din_app/features/taskmanager/presentation/bloc/taskmanager_event.dart';
import 'package:mero_din_app/features/taskmanager/presentation/pages/add_subtask_form.dart';
import 'package:mero_din_app/features/taskmanager/presentation/pages/subtask(2).dart';
import 'remarks_parser.dart';

enum SubTaskMenuAction { edit, delete }

class SubTaskCard extends StatelessWidget {
  final TaskEntity parentTask;
  final TaskInfoEntity subTask;

  const SubTaskCard({
    super.key,
    required this.parentTask,
    required this.subTask,
  });

  void _onEdit(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (_) => AddSubTaskSheet(
        task: parentTask,
        existingSubTask: subTask,
        isEdit: true,
      ),
    );
  }

  void _onDelete(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Delete Sub Task"),
        content: const Text("Are you sure you want to delete this sub task?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              context.read<TaskmanagerBloc>().add(
                    DeleteTaskInfoEvent(subTask.id),
                  );

              ScaffoldMessenger.of(
                context,
              ).showSnackBar(const SnackBar(content: Text("Deleting...")));
            },
            child: const Text("Delete", style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) =>
                SubTaskPage(taskInfoId: subTask.id, task: parentTask),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.shade200,
              blurRadius: 6,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// HEADER
            Row(
              children: [
                _priorityCircle(subTask.priority),
                const SizedBox(width: 10),

                Expanded(
                  child: Text(
                    subTask.title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),

                // _statusChip(subTask.status),

                PopupMenuButton<SubTaskMenuAction>(
                  onSelected: (value) {
                    switch (value) {
                      case SubTaskMenuAction.edit:
                        _onEdit(context);
                        break;

                      case SubTaskMenuAction.delete:
                        _onDelete(context);
                        break;
                    }
                  },
                  itemBuilder: (context) => [
                    const PopupMenuItem(
                      value: SubTaskMenuAction.edit,
                      child: Row(
                        children: [
                          Icon(Icons.edit, size: 16),
                          SizedBox(width: 8),
                          Text("Edit"),
                        ],
                      ),
                    ),
                    const PopupMenuDivider(),
                    const PopupMenuItem(
                      value: SubTaskMenuAction.delete,
                      child: Row(
                        children: [
                          Icon(Icons.delete, size: 16, color: Colors.red),
                          SizedBox(width: 8),
                          Text("Delete", style: TextStyle(color: Colors.red)),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),

            const SizedBox(height: 10),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _metaItem(Icons.flag, subTask.priorityName),
                _metaItem(Icons.timeline, subTask.workStageName),
              ],
            ),

            const SizedBox(height: 6),

            Row(
              children: [
                const Icon(Icons.person, size: 16, color: Colors.grey),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    subTask.involvedEmployeeNames,
                    style: const TextStyle(fontSize: 12),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 10),

            _buildRemarks(subTask.remarks),

            if (subTask.fileUpload != null && subTask.fileUpload!.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 10),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.network(
                    subTask.fileUpload!,
                    height: 140,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _priorityCircle(int priority) {
    Color color;

    switch (priority) {
      case 1:
        color = Colors.green;
        break;
      case 2:
        color = Colors.orange;
        break;
      case 3:
        color = Colors.red;
        break;
      default:
        color = Colors.grey;
    }

    return Container(
      width: 12,
      height: 12,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }

  Widget _statusChip(int status) {
    final isActive = status == 1;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: isActive ? Colors.orange.shade100 : Colors.green.shade100,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        isActive ? "Active" : "Done",
        style: TextStyle(
          fontSize: 12,
          color: isActive ? Colors.orange : Colors.green,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  Widget _metaItem(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 16, color: Colors.grey),
        const SizedBox(width: 4),
        Text(text, style: const TextStyle(fontSize: 12)),
      ],
    );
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
}
