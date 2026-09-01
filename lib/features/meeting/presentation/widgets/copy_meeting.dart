import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:mero_din_app/features/meeting/domain/entities/meeting_entity.dart';
import 'package:mero_din_app/features/meeting/presentation/bloc/meeting_bloc.dart';
import 'package:mero_din_app/features/meeting/presentation/bloc/meeting_event.dart';

import 'package:nepali_utils/nepali_utils.dart';

void copyMeeting(
  BuildContext context,
  MeetingEntity meeting,
  NepaliDateTime newDate,
  int teamInfoID,
) {
  final formattedDate = NepaliDateFormat(
    "yyyy-MM-dd",
    Language.english,
  ).format(newDate);

  final copiedMeeting = MeetingEntity(
    id: meeting.id,
    meetingTitle: meeting.meetingTitle,
    photo: meeting.photo,
    pdf: meeting.pdf,
    voiceDoc: meeting.voiceDoc,
    workStatusID: meeting.workStatusID,
    workStatusName: meeting.workStatusName,
    workStatusColor: meeting.workStatusColor,
    meetingDate: formattedDate,
    startTime: meeting.startTime,
    endTime: meeting.endTime,
    companyName: meeting.companyName,
    meetingType: meeting.meetingType,
    meetingTypeName: meeting.meetingTypeName,
    locationName: meeting.locationName,
    locationID: meeting.locationID,
    moduleID: meeting.moduleID,
    moduleName: meeting.moduleName,
    offMeetingPurpose: meeting.offMeetingPurpose,
    organizerName: meeting.organizerName,
    remarks: meeting.remarks,
    customLocation: meeting.customLocation,
    customRecomend: meeting.customRecomend,
    recomendByContactNo: meeting.recomendByContactNo,
    longitude: meeting.longitude,
    latitude: meeting.latitude,
    personName: meeting.personName,
    personEmail: meeting.personEmail,
    personPhone: meeting.personPhone,
    personAddress: meeting.personAddress,
    personDesignation: meeting.personDesignation,
    noOfPersons: meeting.noOfPersons,
    recommendedBy: meeting.recommendedBy,
    recommendedByNamee: meeting.recommendedByNamee,
    recommendedByAddress: meeting.recommendedByAddress,
    recommendedByPhone: meeting.recommendedByPhone,
    createdByName: meeting.createdByName,
    createdDate: meeting.createdDate,
    createdByPhoto: meeting.createdByPhoto,
    lastModifiedByName: meeting.lastModifiedByName,
    lastModifiedDate: meeting.lastModifiedDate,
    lastModifiedPhoto: meeting.lastModifiedPhoto,
    teamInfoId: teamInfoID,
  );

  context.read<MeetingBloc>().add(AddNewMeeting(copiedMeeting));

  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(
      backgroundColor: Colors.green,
      content: Text('Schedule copied successfully'),
    ),
  );
}
