import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mero_din_app/features/event/domain/entities/event_entity.dart';
import 'package:mero_din_app/features/event/domain/entities/get_event_entity.dart';
import 'package:mero_din_app/features/event/presentation/bloc/event_bloc.dart';
import 'package:mero_din_app/features/event/presentation/bloc/event_event.dart';
import 'package:mero_din_app/features/event/presentation/pages/add_event_form.dart';
// import 'package:mero_din_app/features/event/presentation/pages/event_page.dart';
import 'package:mero_din_app/features/event/presentation/widgets/confirm_delete_dialog.dart';
import 'package:mero_din_app/features/event/presentation/widgets/copy_event.dart';
import 'package:mero_din_app/features/event/presentation/widgets/nepali_date_parser.dart';
import 'package:nepali_date_picker/nepali_date_picker.dart';

class CustomePopMenu extends StatelessWidget {
  const CustomePopMenu({
    super.key,
    required this.data,
    required this.teamInfoID,
  });
  final GetEventEntity data;
  final int teamInfoID;

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<String>(
      icon: Icon(Icons.more_vert),
      onSelected: (value) async {
        final EventEntity eventEntity = EventEntity(
          photoLoc: data.photoLoc,
          pdfLoc: data.pdfLoc,
          voiceDoc: data.voiceDoc,
          priority: data.priority,
          workStatusID: data.workStatusID,
          eventDate: data.eventDate,
          eventTime: data.eventTime,
          eventEndTime: data.eventEndTime,
          eventManagerId: data.eventManagerId,
          eventLocation: "",
          latitude: data.latitude,
          longitude: data.longitude,
          customLocation: data.customLocation,
          customRecomend: data.customRecomend,
          recomendByContactNo: data.recomendByContactNo,
          organizerName: data.organizerName,
          organizerContactNo: data.organizerContactNo,
          otherGuest: data.otherGuest,
          guestTypeID: data.guestTypeID,
          teamInfoId: teamInfoID,
          id: data.id,
          title: data.title,
        );
        if (value == 'edit') {
          showModalBottomSheet(
            context: context,
            isScrollControlled: true,
            builder: (_) => Material(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(16),
              ),
              child: BottomEventForm(
                selectedDate: parseNepaliDate(data.eventDate),
                data: eventEntity,
                teamInfoId: teamInfoID,
              ),
            ),
          );
        } else if (value == 'delete') {
          // context.read<EventBloc>().add(DeleteEvent(data.id));
          final bool? confirmDelete = await showDialog<bool>(
            context: context,
            builder: (context) => const ConfirmDeleteDialog(),
          );

          if (confirmDelete == true) {
            if (!context.mounted) return;
            context.read<EventBloc>().add(DeleteEvent(data.id));
          }
        } else if (value == 'copy') {
          final EventEntity eventEntity = EventEntity(
            photoLoc: data.photoLoc,
            pdfLoc: data.pdfLoc,
            voiceDoc: data.voiceDoc,
            priority: data.priority,
            workStatusID: data.workStatusID,
            eventDate: data.eventDate,
            eventTime: data.eventTime,
            eventEndTime: data.eventEndTime,
            eventManagerId: data.eventManagerId,
            eventLocation: "",
            latitude: data.latitude,
            longitude: data.longitude,
            customLocation: data.customLocation,
            customRecomend: data.customRecomend,
            recomendByContactNo: data.recomendByContactNo,
            organizerName: data.organizerName,
            organizerContactNo: data.organizerContactNo,
            otherGuest: data.otherGuest,
            guestTypeID: data.guestTypeID,
            teamInfoId: teamInfoID,
            id: data.id,
            title: data.title,
          );
          // final DateTime? pickedDate = await showDatePicker(
          //   context: context,
          //   initialDate: DateTime.now(),
          //   firstDate: DateTime(2020, 1, 1),
          //   lastDate: DateTime(2030, 12, 31),
          // );
          final DateTime adDate = DateTime.parse(
            data.eventDate.replaceAll('/', '-'),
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
            copyEvent(context, eventEntity, nepaliDate);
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
