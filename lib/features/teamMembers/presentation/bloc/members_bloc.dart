import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mero_din_app/features/teamMembers/domain/usecases/get_members_usecase.dart';
import 'package:mero_din_app/features/teamMembers/presentation/bloc/members_event.dart';
import 'package:mero_din_app/features/teamMembers/presentation/bloc/members_state.dart';

class MemberBloc extends Bloc<MemberEvent, MemberState> {
  final GetMembersUseCase getMembersUseCase;

  MemberBloc(this.getMembersUseCase) : super(MemberInitial()) {
    on<FetchMembers>((event, emit) async {
      emit(MemberLoading());
      try {
        final members = await getMembersUseCase(event.teamId);
        emit(MemberLoaded(members));
      } catch (e) {
        emit(MemberError(e.toString()));
      }
    });
  }
}
