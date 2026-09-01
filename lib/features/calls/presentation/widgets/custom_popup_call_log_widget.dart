import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mero_din_app/core/common/widgets/confirm_delete_widget.dart';
import 'package:mero_din_app/features/calls/domain/entities/call_log_entity.dart';
import 'package:mero_din_app/features/calls/presentation/bloc/call_log_bloc.dart';
import 'package:mero_din_app/features/calls/presentation/bloc/call_log_event.dart';
import 'package:mero_din_app/features/calls/presentation/pages/add_calls_form.dart';
import 'package:mero_din_app/features/calls/presentation/pages/call_page.dart';
import 'package:mero_din_app/features/calls/presentation/widgets/copy_call_logs.dart';

import 'package:nepali_date_picker/nepali_date_picker.dart';

class CustomCallLogsPopMenu extends StatelessWidget {
  const CustomCallLogsPopMenu({
    super.key,
    required this.data,
    required this.teamInfoID,
  });
  final CallLogEntity data;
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
              child: BottomCallsForm(
                selectedDate: parseNepaliDate(data.callDate),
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
            context.read<CallLogBloc>().add(DeleteCallLog(data.id));
          }
        } else if (value == 'copy') {
          final DateTime adDate = DateTime.parse(
            data.callDate.replaceAll('/', '-'),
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
            copyCallLogs(context, data, nepaliDate, teamInfoID);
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
