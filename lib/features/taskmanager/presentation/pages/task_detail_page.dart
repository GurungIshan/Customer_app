import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mero_din_app/features/taskmanager/domain/entities/task_entity.dart';
import 'package:mero_din_app/features/taskmanager/domain/entities/task_info_entity.dart';
import 'package:mero_din_app/features/taskmanager/presentation/bloc/taskmanager_bloc.dart';
import 'package:mero_din_app/features/taskmanager/presentation/bloc/taskmanager_event.dart';
// import 'package:mero_din_app/features/taskmanager/presentation/bloc/taskmanager_event.dart';
import 'package:mero_din_app/features/taskmanager/presentation/bloc/taskmanager_state.dart';
import 'package:mero_din_app/features/taskmanager/presentation/pages/task_info_tab.dart';
import 'package:mero_din_app/features/taskmanager/presentation/widgets/kanban_tab.dart';
import 'package:mero_din_app/features/taskmanager/presentation/widgets/timeline_tab.dart';
// import 'package:mero_din_app/features/taskmanager/presentation/widgets/kanban_tab.dart';
// import 'package:mero_din_app/features/taskmanager/presentation/widgets/timeline_tab.dart';

class TaskDetailPage extends StatefulWidget {
  final TaskEntity task;
  final List<TaskInfoEntity> subTasks;

  const TaskDetailPage({super.key, required this.task, required this.subTasks});

  @override
  State<TaskDetailPage> createState() => _TaskDetailPageState();
}

class _TaskDetailPageState extends State<TaskDetailPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();

    _tabController = TabController(length: 3, vsync: this);

    Future.microtask(() {
      context.read<TaskmanagerBloc>().add(TaskInfoEvent(widget.task.id));
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
            context.read<TaskmanagerBloc>().add(LoadTaskData());
          },
        ),
        title: Text(widget.task.title),
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: "Task"),
            // Tab(text: "Timeline"),
            Tab(text: "Kanban"),
          ],
        ),
      ),

      body: TabBarView(
        controller: _tabController,
        children: [
          /// ================= TASK TAB =================
          BlocBuilder<TaskmanagerBloc, TaskManagerState>(
            builder: (context, state) {
              if (state is TaskInfoLoading) {
                return const Center(child: CircularProgressIndicator());
              }

              if (state is TaskInfoError) {
                return Center(child: Text(state.message));
              }

              if (state is TaskInfoLoaded) {
                return TaskInfoTab(task: widget.task);
              }

              return const Center(child: Text("No Tasks"));
            },
          ),

          /// ================= TIMELINE TAB =================
          // TimelinePage(projectId: widget.task.id),

          /// ================= KANBAN TAB =================
          KanbanDropdownPage(projectId: widget.task.id),
        ],
      ),
    );
  }
}
