import 'package:mero_din_app/features/RemainderInfo/domain/entities/remainder_info_entity.dart';

abstract class RemainderInfoState {}

class RemainderInfoInitial extends RemainderInfoState {}

class RemainderInfoLoading extends RemainderInfoState {}

class RemainderInfoLoaded extends RemainderInfoState {
  final List<RemainderInfoEntity> remainderInfos;
  RemainderInfoLoaded(this.remainderInfos);
}

class GetRemainderInfoLoaded extends RemainderInfoState {
  final List<RemainderInfoGroupEntity> remainderInfos;
  GetRemainderInfoLoaded(this.remainderInfos);
}

class RemainderInfoSuccess extends RemainderInfoState {}

class RemainderInfoError extends RemainderInfoState {
  final String message;
  RemainderInfoError(this.message);
}
