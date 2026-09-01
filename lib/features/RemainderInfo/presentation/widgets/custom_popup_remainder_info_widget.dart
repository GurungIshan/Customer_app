import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mero_din_app/core/common/widgets/confirm_delete_widget.dart';

import 'package:mero_din_app/features/RemainderInfo/domain/entities/remainder_info_entity.dart';
import 'package:mero_din_app/features/RemainderInfo/presentation/bloc/remainder_info_bloc.dart';
import 'package:mero_din_app/features/RemainderInfo/presentation/bloc/remainder_info_event.dart';
import 'package:mero_din_app/features/RemainderInfo/presentation/pages/add_remainder_info_form.dart';
import 'package:mero_din_app/features/RemainderInfo/presentation/widgets/copy_remainder.dart';
import 'package:mero_din_app/features/calls/presentation/pages/call_page.dart';

import 'package:nepali_date_picker/nepali_date_picker.dart';

class CustomRemainderInfosPopMenu extends StatelessWidget {
  const CustomRemainderInfosPopMenu({
    super.key,
    required this.data,
    required this.teamInfoID,
  });
  final RemainderInfoEntity data;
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
              child: BottomRemainderForm(
                selectedDate: parseNepaliDate(data.remindDate),
                data: data,
                teamInfoId: teamInfoID,
              ),
            ),
          );
        } else if (value == 'delete') {
          final bool? confirmDelete = await showDialog<bool>(
            context: context,
            builder: (context) => const ConfirmDeleteDialogCommon(),
          );

          if (confirmDelete == true) {
            if (!context.mounted) return;
            context.read<RemainderInfoBloc>().add(DeleteRemainderInfo(data.id));
          }
        } else if (value == 'copy') {
          final DateTime adDate = DateTime.parse(
            data.remindDate.replaceAll('/', '-'),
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
            copyRemainderInfo(context, data, nepaliDate, teamInfoID);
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
