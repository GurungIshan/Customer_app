import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mero_din_app/features/calls/domain/entities/call_log_entity.dart';
import 'package:mero_din_app/features/calls/presentation/bloc/call_log_bloc.dart';
import 'package:mero_din_app/features/calls/presentation/bloc/call_log_event.dart';

import 'package:nepali_utils/nepali_utils.dart';

void copyCallLogs(
  BuildContext context,
  CallLogEntity callLogs,
  NepaliDateTime newDate,
  int teamInfoID,
) {
  final formattedDate = NepaliDateFormat(
    "yyyy-MM-dd",
    Language.english,
  ).format(newDate);

  final copiedCallLogs = CallLogEntity(
    id: callLogs.id,

    createdByName: callLogs.createdByName,
    createdDate: callLogs.createdDate,
    createdByPhoto: callLogs.createdByPhoto,
    lastModifiedByName: callLogs.lastModifiedByName,
    lastModifiedDate: callLogs.lastModifiedDate,
    lastModifiedPhoto: callLogs.lastModifiedPhoto,
    teamInfoId: teamInfoID,
    phoneNo: callLogs.phoneNo,
    name: callLogs.name,
    address: callLogs.address,
    callDate: formattedDate,
    callTime: callLogs.callTime,
    callRecieveBy: callLogs.callRecieveBy,
    callReceivedByName: callLogs.callReceivedByName,
    purpose: callLogs.purpose,
  );

  context.read<CallLogBloc>().add(AddNewCallLog(copiedCallLogs));

  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(
      backgroundColor: Colors.green,
      content: Text('Schedule copied successfully'),
    ),
  );
}
