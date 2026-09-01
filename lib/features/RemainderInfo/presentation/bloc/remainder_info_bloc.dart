import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mero_din_app/features/RemainderInfo/domain/usecases/add_remainder_info_usecase.dart';
import 'package:mero_din_app/features/RemainderInfo/domain/usecases/delete_remainder_info_usecase.dart';
import 'package:mero_din_app/features/RemainderInfo/domain/usecases/get_remainder_info_usecase.dart';
import 'package:mero_din_app/features/RemainderInfo/domain/usecases/update_remainder_info_usecase.dart';
import 'package:mero_din_app/features/RemainderInfo/presentation/bloc/remainder_info_event.dart';
import 'package:mero_din_app/features/RemainderInfo/presentation/bloc/remainder_info_state.dart';

class RemainderInfoBloc extends Bloc<RemainderInfoEvent, RemainderInfoState> {
  final GetRemainderInfoUseCase getRemainderInfos;
  final AddRemainderInfoUseCase addRemainderInfo;
  final DeleteRemainderInfoUsecase deleteRemainderInfo;
  final UpdateRemainderInfoUsecase updateRemainderInfo;

  RemainderInfoBloc(
    this.getRemainderInfos,
    this.addRemainderInfo,
    this.deleteRemainderInfo,
    this.updateRemainderInfo,
  ) : super(RemainderInfoInitial()) {
    on<LoadRemainderInfos>((remainderInfo, emit) async {
      emit(RemainderInfoLoading());
      try {
        final remainderInfos = await getRemainderInfos(
          remainderInfo.fromDate,
          remainderInfo.toDate,
          remainderInfo.teamInfoID,
        );
        emit(GetRemainderInfoLoaded(remainderInfos));
      } catch (e) {
        emit(RemainderInfoError(e.toString()));
      }
    });

    on<AddNewRemainderInfo>((remainderInfo, emit) async {
      try {
        await addRemainderInfo(remainderInfo.remainderInfo);
        emit(RemainderInfoSuccess());
      } catch (e) {
        emit(RemainderInfoError(e.toString()));
      }
    });
    on<DeleteRemainderInfo>((remainderInfo, emit) async {
      emit(RemainderInfoLoading());
      try {
        final response = await deleteRemainderInfo.execute(
          remainderInfo.remainderInfoID,
        );
        if (response.success) {
          emit(RemainderInfoSuccess());
        } else {
          emit(RemainderInfoError(response.message));
        }
      } catch (e) {
        emit(RemainderInfoError(e.toString()));
      }
    });
    on<UpdateRemainderInfo>((remainderInfo, emit) async {
      emit(RemainderInfoLoading());
      try {
        final response = await updateRemainderInfo.execute(
          remainderInfo.remainderInfoEntity,
        );
        if (response.success) {
          emit(RemainderInfoSuccess());
        } else {
          emit(RemainderInfoError(response.message));
        }
      } catch (e) {
        emit(RemainderInfoError(e.toString()));
      }
    });
  }
}
