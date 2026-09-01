import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mero_din_app/core/utils/drawer.dart';
import 'package:mero_din_app/features/currentTeamInfo/domain/entities/current_team_info_entity.dart';
import 'package:mero_din_app/features/taskmanager/presentation/bloc/taskmanager_bloc.dart';
import 'package:mero_din_app/features/taskmanager/presentation/bloc/taskmanager_event.dart';
import 'package:mero_din_app/features/taskmanager/presentation/bloc/taskmanager_state.dart';
import 'package:mero_din_app/features/taskmanager/presentation/pages/add_task_form.dart';
import 'package:mero_din_app/features/taskmanager/presentation/pages/task_detail_page.dart';
import 'package:mero_din_app/features/taskmanager/presentation/widgets/taskcard.dart';

@RoutePage()
class TaskmanagerPage extends StatefulWidget {
  const TaskmanagerPage({super.key, this.currentTeamInfo});

  final CurrentTeamInfoEntity? currentTeamInfo;

  @override
  State<TaskmanagerPage> createState() => _TaskmanagerPageState();
}

class _TaskmanagerPageState extends State<TaskmanagerPage> {
  bool isSearching = false;

  TextEditingController searchController = TextEditingController();

  int? priority;
  int? selectedEmployeeId;
  @override
  void initState() {
    context.read<TaskmanagerBloc>().add(LoadTaskData());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:
            isSearching ? const Text("Search Project") : const Text("Projects"),
        elevation: 1,
        actions: [
          IconButton(
            icon: Icon(isSearching ? Icons.close : Icons.search),
            onPressed: () {
              setState(() {
                isSearching = !isSearching;

                if (!isSearching) {
                  searchController.clear();
                  priority = null;
                  selectedEmployeeId = null;
                }
              });
            },
          ),
          if (!isSearching)
            IconButton(
              icon: const Icon(Icons.add),
              onPressed: () {
                showModalBottomSheet(
                  context: context,
                  isScrollControlled: true,
                  shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(16),
                    ),
                  ),
                  builder: (_) => AddTaskForm(
                    teamInfoID: widget.currentTeamInfo?.id,
                    existingTask: null,
                  ),
                );
              },
            ),
        ],
      ),

      // const SizedBox(width: 10),
      // drawer: AppDrawer(currentTeamInfo: widget.currentTeamInfo),
      body: BlocListener<TaskmanagerBloc, TaskManagerState>(
        listener: (context, state) {
          if (state is TaskActionSuccess) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.message)));
          } else if (state is TaskManagerError) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.message)));
          }
        },
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: BlocBuilder<TaskmanagerBloc, TaskManagerState>(
            builder: (context, state) {
              if (state is TaskDataLoaded) {
                final tasks = state.tasks;
                final prioritiesList = state.priorities;

                final filteredTasks = tasks.where((task) {
                  final matchesSearch = searchController.text.isEmpty ||
                      task.title.toLowerCase().contains(
                            searchController.text.toLowerCase(),
                          );

                  final matchesPriority =
                      priority == null || task.priority == priority;

                  final matchesEmployee = selectedEmployeeId == null ||
                      task.projectHeadId == selectedEmployeeId;

                  return matchesSearch && matchesPriority && matchesEmployee;
                }).toList();

                return Column(
                  children: [
                    if (isSearching)
                      Padding(
                        padding: const EdgeInsets.all(12),
                        child: Column(
                          children: [
                            TextField(
                              controller: searchController,
                              decoration: const InputDecoration(
                                labelText: "Search project",
                                border: OutlineInputBorder(),
                                prefixIcon: Icon(Icons.search),
                              ),
                              onChanged: (value) {
                                setState(() {});
                              },
                            ),
                            const SizedBox(height: 10),
                            DropdownButtonFormField<int>(
                              value: priority,
                              decoration: const InputDecoration(
                                labelText: "Priority",
                                border: OutlineInputBorder(),
                              ),
                              items: const [
                                DropdownMenuItem(value: 1, child: Text("Low")),
                                DropdownMenuItem(
                                  value: 2,
                                  child: Text("Medium"),
                                ),
                                DropdownMenuItem(value: 3, child: Text("High")),
                                DropdownMenuItem(
                                  value: 4,
                                  child: Text("Critical"),
                                ),
                                DropdownMenuItem(
                                  value: 5,
                                  child: Text("Urgent"),
                                ),
                              ],
                              onChanged: (value) {
                                setState(() {
                                  priority = value;
                                });
                              },
                            ),
                            const SizedBox(height: 10),
                            BlocBuilder<TaskmanagerBloc, TaskManagerState>(
                              builder: (context, state) {
                                if (state is TaskDataLoaded) {
                                  return DropdownButtonFormField<int>(
                                    value: selectedEmployeeId,
                                    decoration: const InputDecoration(
                                      labelText: "Employee",
                                      border: OutlineInputBorder(),
                                    ),
                                    items: state.employees
                                        .map(
                                          (e) => DropdownMenuItem<int>(
                                            value: e.employeeID,
                                            child: Text(e.fullName),
                                          ),
                                        )
                                        .toList(),
                                    onChanged: (value) {
                                      setState(() {
                                        selectedEmployeeId = value;
                                      });
                                    },
                                  );
                                }
                                return const SizedBox();
                              },
                            ),
                          ],
                        ),
                      ),
                    Expanded(
                      child: BlocBuilder<TaskmanagerBloc, TaskManagerState>(
                        builder: (context, state) {
                          if (state is TaskDataLoaded) {
                            final tasks = state.tasks;

                            final filteredTasks = tasks.where((task) {
                              final matchesSearch =
                                  searchController.text.isEmpty ||
                                      task.title.toLowerCase().contains(
                                            searchController.text.toLowerCase(),
                                          );

                              final matchesPriority =
                                  priority == null || task.priority == priority;

                              final matchesEmployee =
                                  selectedEmployeeId == null ||
                                      task.projectHeadId == selectedEmployeeId;

                              return matchesSearch &&
                                  matchesPriority &&
                                  matchesEmployee;
                            }).toList();

                            return RefreshIndicator(
                              onRefresh: () async {
                                context.read<TaskmanagerBloc>().add(
                                      LoadTaskData(),
                                    );
                              },
                              child: ListView.builder(
                                itemCount: filteredTasks.length,
                                itemBuilder: (context, index) {
                                  final task = filteredTasks[index];

                                  return TaskCard(
                                    task: task,
                                    priority: state.priorities,
                                    onTap: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (_) => TaskDetailPage(
                                            task: task,
                                            subTasks: [],
                                          ),
                                        ),
                                      );
                                    },
                                    onEdit: (task) {
                                      showModalBottomSheet(
                                        context: context,
                                        isScrollControlled: true,
                                        shape: const RoundedRectangleBorder(
                                          borderRadius: BorderRadius.vertical(
                                            top: Radius.circular(16),
                                          ),
                                        ),
                                        builder: (_) => AddTaskForm(
                                          teamInfoID:
                                              widget.currentTeamInfo?.id,
                                          existingTask: task,
                                        ),
                                      );
                                    },
                                    onDelete: (id) {
                                      showDialog(
                                        context: context,
                                        builder: (_) => AlertDialog(
                                          title: const Text("Delete Task"),
                                          content: const Text("Are you sure?"),
                                          actions: [
                                            TextButton(
                                              onPressed: () =>
                                                  Navigator.pop(context),
                                              child: const Text("Cancel"),
                                            ),
                                            TextButton(
                                              onPressed: () {
                                                Navigator.pop(context);
                                                context
                                                    .read<TaskmanagerBloc>()
                                                    .add(DeleteTaskEvent(id));
                                              },
                                              child: const Text("Delete"),
                                            ),
                                          ],
                                        ),
                                      );
                                    },
                                  );
                                },
                              ),
                            );
                          }

                          return const Center(
                            child: CircularProgressIndicator(),
                          );
                        },
                      ),
                    ),
                  ],
                );
              }

              return const SizedBox();
            },
          ),
        ),
      ),
    );
  }
}
