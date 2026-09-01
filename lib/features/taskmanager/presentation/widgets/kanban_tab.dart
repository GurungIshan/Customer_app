import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mero_din_app/features/taskmanager/presentation/bloc/taskmanager_bloc.dart';
import 'package:mero_din_app/features/taskmanager/presentation/bloc/taskmanager_event.dart';
import 'package:mero_din_app/features/taskmanager/presentation/bloc/taskmanager_state.dart';
// import 'package:mero_din_app/features/taskmanager/presentation/pages/add_subtask_form.dart';
// import 'package:mero_din_app/features/taskmanager/presentation/pages/add_subtask_form.dart';

class KanbanDropdownPage extends StatefulWidget {
  final int projectId;

  const KanbanDropdownPage({super.key, required this.projectId});

  @override
  State<KanbanDropdownPage> createState() => _KanbanDropdownPageState();
}

class _KanbanDropdownPageState extends State<KanbanDropdownPage> {
  String selectedStatus = "Backlog";

  final List<String> statuses = [
    "Backlog",
    "NotStarted",
    "InProgress",
    "Completed",
    "OnHold",
  ];

  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      context.read<TaskmanagerBloc>().add(FetchKanbanEvent(widget.projectId));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<TaskmanagerBloc, TaskManagerState>(
        builder: (context, state) {
          if (state is TaskInfoLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is TaskInfoError) {
            return Center(child: Text(state.message));
          }

          if (state is KanbanLoaded) {
            final columns = state.data.columns;

            final selectedColumn = columns.firstWhere(
              (e) =>
                  e.name.toLowerCase().trim() ==
                  selectedStatus.toLowerCase().trim(),
              orElse: () => columns.first,
            );

            return Stack(
              children: [
                Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildDropdown(),
                      const SizedBox(height: 15),
                      Expanded(
                        child: selectedColumn.taskList.isEmpty
                            ? const Center(child: Text("No Tasks Found"))
                            : ListView.builder(
                                itemCount: selectedColumn.taskList.length,
                                itemBuilder: (context, index) {
                                  final task = selectedColumn.taskList[index];
                                  return _taskCard(task);
                                },
                              ),
                      ),
                    ],
                  ),
                ),

                /// CUSTOM ADD BUTTON (POSITIONED)
                // Positioned(
                //   bottom: 20,
                //   right: 20,
                //   child: InkWell(
                //     // onTap: _openAddTaskSheet,
                //     child: Container(
                //       padding: const EdgeInsets.all(14),
                //       decoration: BoxDecoration(
                //         color: Colors.green,
                //         borderRadius: BorderRadius.circular(16),
                //         boxShadow: const [
                //           BoxShadow(
                //             color: Colors.black26,
                //             blurRadius: 8,
                //             offset: Offset(0, 4),
                //           ),
                //         ],
                //       ),
                //       child: const Icon(Icons.add, color: Colors.white),
                //     ),
                //   ),
                // ),
              ],
            );
          }

          return const SizedBox();
        },
      ),
    );
  }

  /// DROPDOWN WIDGET
  Widget _buildDropdown() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey),
        borderRadius: BorderRadius.circular(10),
      ),
      child: DropdownButton<String>(
        value: selectedStatus,
        isExpanded: true,
        underline: const SizedBox(),
        items: statuses.map((status) {
          return DropdownMenuItem(value: status, child: Text(status));
        }).toList(),
        onChanged: (value) {
          setState(() {
            selectedStatus = value!;
          });
        },
      ),
    );
  }

  /// TASK CARD

  Widget _taskCard(dynamic task) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// LEFT STATUS INDICATOR
            Container(
              width: 6,
              height: 60,
              decoration: BoxDecoration(
                color: _getPriorityColor(task.priorityName),
                borderRadius: BorderRadius.circular(20),
              ),
            ),

            const SizedBox(width: 12),

            /// MAIN CONTENT
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /// TITLE
                  Text(
                    task.title ?? "No Title",
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),

                  const SizedBox(height: 6),

                  /// PRIORITY CHIP
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: _getPriorityColor(
                        task.priorityName,
                      ).withOpacity(0.15),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      task.priorityName ?? "Normal",
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: _getPriorityColor(task.priorityName),
                      ),
                    ),
                  ),

                  const SizedBox(height: 8),

                  /// EMPLOYEES
                  if (task.involvedEmployeesNames != null &&
                      task.involvedEmployeesNames!.isNotEmpty)
                    Row(
                      children: [
                        const Icon(Icons.group, size: 16, color: Colors.grey),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            task.involvedEmployeesNames!,
                            style: const TextStyle(
                              fontSize: 13,
                              color: Colors.grey,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                ],
              ),
            ),

            const SizedBox(width: 10),

            /// RIGHT IMAGE / ICON
            task.fileUpload != null
                ? ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Image.network(
                      task.fileUpload!,
                      width: 55,
                      height: 55,
                      fit: BoxFit.cover,
                    ),
                  )
                : Container(
                    width: 55,
                    height: 55,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade200,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(Icons.task, color: Colors.grey),
                  ),
          ],
        ),
      ),
    );
  }

  Color _getPriorityColor(String? priority) {
    switch (priority?.toLowerCase()) {
      case "high":
        return Colors.red;
      case "medium":
        return Colors.orange;
      case "low":
        return Colors.green;
      default:
        return Colors.blueGrey;
    }
  }

  /// OPEN BOTTOM SHEET
  // void _openAddTaskSheet() {
  //   showModalBottomSheet(
  //     context: context,
  //     isScrollControlled: true,
  //     builder: (_) => const AddSubTaskSheet(),
  //   );
  // }
}
