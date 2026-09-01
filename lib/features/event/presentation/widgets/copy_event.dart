import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mero_din_app/features/event/domain/entities/event_entity.dart';

import 'package:mero_din_app/features/event/presentation/bloc/event_bloc.dart';
import 'package:mero_din_app/features/event/presentation/bloc/event_event.dart';

import 'package:nepali_utils/nepali_utils.dart';

void copyEvent(
  BuildContext context,
  EventEntity event,
  NepaliDateTime newDate,
) {
  final formattedDate = NepaliDateFormat(
    "yyyy-MM-dd",
    Language.english,
  ).format(newDate);

  final copiedEvent = EventEntity(
    id: event.id,
    title: event.title,

    priority: event.priority,

    photoLoc: event.photoLoc,
    pdfLoc: event.pdfLoc,
    voiceDoc: event.voiceDoc,
    workStatusID: event.workStatusID,
    eventDate: formattedDate,
    eventTime: event.eventTime,
    eventEndTime: event.eventEndTime,
    eventManagerId: event.eventManagerId,
    eventLocation: event.eventLocation,
    latitude: event.latitude,
    longitude: event.longitude,
    customLocation: event.customLocation,
    customRecomend: event.customRecomend,
    recomendByContactNo: event.recomendByContactNo,
    organizerName: event.organizerName,
    organizerContactNo: event.organizerContactNo,
    otherGuest: event.otherGuest,
    guestTypeID: event.guestTypeID,
    teamInfoId: event.teamInfoId,
  );

  context.read<EventBloc>().add(AddNewEvent(copiedEvent));

  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(
      backgroundColor: Colors.green,
      content: Text('Schedule copied successfully'),
    ),
  );
}
