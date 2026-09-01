import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mero_din_app/features/taskmanager/domain/entities/task_entity.dart';
// import 'package:mero_din_app/features/taskmanager/domain/entities/task_info_entity.dart';
import 'package:mero_din_app/features/taskmanager/presentation/bloc/taskmanager_bloc.dart';
import 'package:mero_din_app/features/taskmanager/presentation/bloc/taskmanager_event.dart';
import 'package:mero_din_app/features/taskmanager/presentation/bloc/taskmanager_state.dart';
import 'package:mero_din_app/features/taskmanager/presentation/pages/subtask_bottom_sheet.dart';
import 'package:mero_din_app/features/taskmanager/presentation/widgets/sub_task_card.dart';

class TaskInfoTab extends StatelessWidget {
  final TaskEntity task;
  // final List<TaskInfoEntity> subTasks;

  const TaskInfoTab({super.key, required this.task});

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        context.read<TaskmanagerBloc>().add(TaskInfoEvent(task.id));
        return true;
      },
      child: Stack(
        children: [
          BlocBuilder<TaskmanagerBloc, TaskManagerState>(
            builder: (context, state) {
              if (state is TaskInfoLoading) {
                return const Center(child: CircularProgressIndicator());
              }

              if (state is TaskInfoLoaded) {
                final subTasks = state.tasks;

                return RefreshIndicator(
                  onRefresh: () async {
                    context.read<TaskmanagerBloc>().add(TaskInfoEvent(task.id));
                  },
                  child: subTasks.isEmpty
                      ? ListView(
                          children: const [
                            SizedBox(height: 300),
                            Center(child: Text("No Tasks")),
                          ],
                        )
                      : ListView.builder(
                          padding: const EdgeInsets.all(12),
                          itemCount: subTasks.length,
                          itemBuilder: (context, index) {
                            return SubTaskCard(
                              subTask: subTasks[index],
                              parentTask: task,
                            );
                          },
                        ),
                );
              }

              return const SizedBox();
            },
          ),

          Positioned(
            bottom: 20,
            right: 20,
            child: FloatingActionButton(
              onPressed: () => showAddSubTaskBottomSheet(context, task),
              child: const Icon(Icons.add),
            ),
          ),
        ],
      ),
    );
  }
}
