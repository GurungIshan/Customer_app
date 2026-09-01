import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mero_din_app/core/common/widgets/confirm_delete_widget.dart';

import 'package:mero_din_app/features/event/presentation/widgets/nepali_date_parser.dart';
import 'package:mero_din_app/features/meeting/domain/entities/meeting_entity.dart';
import 'package:mero_din_app/features/meeting/presentation/bloc/meeting_bloc.dart';
import 'package:mero_din_app/features/meeting/presentation/bloc/meeting_event.dart';
import 'package:mero_din_app/features/meeting/presentation/pages/add_meeting_form.dart';
import 'package:mero_din_app/features/meeting/presentation/widgets/copy_meeting.dart';
import 'package:nepali_date_picker/nepali_date_picker.dart';

class CustomMeetingPopMenu extends StatelessWidget {
  const CustomMeetingPopMenu({
    super.key,
    required this.data,
    required this.teamInfoID,
  });
  final MeetingEntity data;
  final int teamInfoID;

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<String>(
      icon: Icon(Icons.more_vert),
      onSelected: (value) async {
        if (value == 'edit') {
          showModalBottomSheet(
            context: context,
            isScrollControlled: true,
            builder: (_) => Material(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(16),
              ),
              child: BottomMeetingForm(
                selectedDate: parseNepaliDate(data.meetingDate),
                data: data,
                teamInfoId: teamInfoID,
              ),
            ),
          );
        } else if (value == 'delete') {
          // context.read<EventBloc>().add(DeleteEvent(data.id));
          final bool? confirmDelete = await showDialog<bool>(
            context: context,
            builder: (context) => const ConfirmDeleteDialogCommon(),
          );

          if (confirmDelete == true) {
            if (!context.mounted) return;
            context.read<MeetingBloc>().add(DeleteMeeting(data.id));
          }
        } else if (value == 'copy') {
          final DateTime adDate = DateTime.parse(
            data.meetingDate.replaceAll('/', '-'),
          );

          final NepaliDateTime dateTime = adDate.toNepaliDateTime();
          final pickedDate = await showNepaliDatePicker(
            context: context,
            initialDate: dateTime,
            firstDate: NepaliDateTime(1970, 2, 5),
            lastDate: NepaliDateTime(2250, 11, 6),
            initialDatePickerMode: DatePickerMode.day,
          );

          if (pickedDate != null) {
            final NepaliDateTime nepaliDate = pickedDate;
            if (!context.mounted) return;
            copyMeeting(context, data, nepaliDate, teamInfoID);
          }
        }
      },
      itemBuilder: (BuildContext context) => [
        PopupMenuItem(value: 'edit', child: Text('Edit')),
        PopupMenuItem(value: 'delete', child: Text('Delete')),
        PopupMenuItem(value: 'copy', child: Text('Copy')),
      ],
    );
  }
}
