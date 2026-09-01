import 'package:mero_din_app/features/RemainderInfo/domain/entities/remainder_info_entity.dart';

abstract class RemainderInfoEvent {}

class LoadRemainderInfos extends RemainderInfoEvent {
  String fromDate;
  String toDate;
  int teamInfoID;
  LoadRemainderInfos(this.fromDate, this.toDate, this.teamInfoID);
}

class AddNewRemainderInfo extends RemainderInfoEvent {
  final RemainderInfoEntity remainderInfo;
  AddNewRemainderInfo(this.remainderInfo);
}

class DeleteRemainderInfo extends RemainderInfoEvent {
  final int remainderInfoID;

  DeleteRemainderInfo(this.remainderInfoID);
}

class UpdateRemainderInfo extends RemainderInfoEvent {
  final RemainderInfoEntity remainderInfoEntity;

  UpdateRemainderInfo(this.remainderInfoEntity);
}
