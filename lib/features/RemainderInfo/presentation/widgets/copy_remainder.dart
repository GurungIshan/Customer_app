import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mero_din_app/features/RemainderInfo/domain/entities/remainder_info_entity.dart';
import 'package:mero_din_app/features/RemainderInfo/presentation/bloc/remainder_info_bloc.dart';
import 'package:mero_din_app/features/RemainderInfo/presentation/bloc/remainder_info_event.dart';

import 'package:nepali_utils/nepali_utils.dart';

void copyRemainderInfo(
  BuildContext context,
  RemainderInfoEntity remainderInfo,
  NepaliDateTime newDate,
  int teamInfoID,
) {
  final formattedDate = NepaliDateFormat(
    "yyyy-MM-dd",
    Language.english,
  ).format(newDate);
  final RemainderInfoEntity data = RemainderInfoEntity(
    id: remainderInfo.id,
    phoneNo: remainderInfo.phoneNo,
    description: remainderInfo.description,
    remindDate: formattedDate,
    remindTime: remainderInfo.remindTime,
    personName: remainderInfo.personName,
    photoLoc: remainderInfo.photoLoc,
    pdfLoc: remainderInfo.pdfLoc,
    voiceDoc: remainderInfo.voiceDoc,
    teamInfoId: teamInfoID,
  );

  context.read<RemainderInfoBloc>().add(AddNewRemainderInfo(data));

  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(
      backgroundColor: Colors.green,
      content: Text('Remainder copied successfully'),
    ),
  );
}
