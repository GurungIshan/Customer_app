import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mero_din_app/features/schedule/domain/entities/get_schedule_entity.dart';
import 'package:mero_din_app/features/schedule/domain/entities/schedule_entity.dart';
import 'package:mero_din_app/features/schedule/presentation/bloc/schedule_bloc.dart';
import 'package:mero_din_app/features/schedule/presentation/bloc/schedule_event.dart';
import 'package:nepali_utils/nepali_utils.dart';

void copySchedule(
  BuildContext context,
  GetScheduleEntity schedule,
  NepaliDateTime newDate,
  int teaminfoId,
) {
  final formattedDate = NepaliDateFormat(
    "yyyy-MM-dd",
    Language.english,
  ).format(newDate);

  final copiedSchedule = ScheduleEntity(
    id: 0,
    title: schedule.title,
    scheduleDate: formattedDate,
    scheduleTime: schedule.scheduleTime,
    endTime: schedule.endTime,
    guest: schedule.guest,
    priority: schedule.priority,
    description: schedule.description,
    visibility: schedule.visibility,
    teamInfoId: teaminfoId,
  );

  context.read<ScheduleBloc>().add(AddNewSchedule(copiedSchedule));

  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(
      backgroundColor: Colors.green,
      content: Text('Schedule copied successfully'),
    ),
  );
}
