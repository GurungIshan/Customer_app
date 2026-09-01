import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:mero_din_app/features/taskmanager/domain/entities/task_entity.dart';
import 'package:mero_din_app/features/taskmanager/presentation/bloc/taskmanager_bloc.dart';
import 'package:mero_din_app/features/taskmanager/presentation/bloc/taskmanager_event.dart';
import 'package:mero_din_app/features/taskmanager/presentation/pages/add_subtask_form.dart';

void showAddSubTaskBottomSheet(BuildContext context, TaskEntity task) {
  context.read<TaskmanagerBloc>().add(LoadTaskData());

  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (ctx) => BlocProvider.value(
      value: context.read<TaskmanagerBloc>(),
      child: AddSubTaskSheet(task: task),
    ),
  );
}
