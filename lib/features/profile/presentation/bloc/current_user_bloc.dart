import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mero_din_app/features/profile/domain/usecases/edit_current_user_usercase.dart';
import 'package:mero_din_app/features/profile/domain/usecases/get_current_user_usercase.dart';

import '../../../../core/errors/no_internet_exception.dart';
import 'current_user_event.dart';
import 'current_user_state.dart';

class CurrentUserBloc extends Bloc<CurrentUserEvent, CurrentUserState> {
  final GetCurrentUserUsercase currentUserUsercase;
  final EditCurrentUserUsercase editCurrentUserUsercase;
  CurrentUserBloc(this.currentUserUsercase, this.editCurrentUserUsercase)
    : super(CurrentUserInitial()) {
    on<CurrentUserEvent>((event, emit) async {
      emit(CurrentUserLoading());
      try {
        final currentUser = await currentUserUsercase();
        emit(CurrentUserLoaded(currentUser));
      } on NoInternetException catch (_) {
        emit(CurrentUserNoInternet("No Internet Connection"));
      } catch (e) {
        emit(CurrentUserError(e.toString()));
      }
    });
    on<EditCurrentUser>((event, emit) async {
      emit(CurrentUserLoading());
      try {
        final editCurrentUser = await editCurrentUserUsercase(
          event.currentUserEntity,
        );
        emit(CurrectUserUpdated());
        // emit(CurrentUserLoaded(editCurrentUser));
        // if (editCurrentUser.success) {
        //   final currentUser = await currentUserUsercase();
        //   emit(CurrentUserLoaded(currentUser));
        // } else {
        //   emit(CurrentUserError(editCurrentUser.message));
        // }
      } on NoInternetException catch (_) {
        emit(CurrentUserNoInternet("No Internet Connection"));
      } catch (e) {
        emit(CurrentUserError(e.toString()));
      }
    });
    // on<EditCurrentUser>((event, emit) async {
    //   emit(CurrentUserLoading());
    //   try {
    //     final editCurrentUser = await editCurrentUserUsercase(
    //       event.currentUserEntity,
    //     );
    //     // emit(CurrentUserLoaded(editCurrentUser));
    //     if (editCurrentUser.success) {
    //       final currentUser = await currentUserUsercase();
    //       emit(CurrentUserLoaded(currentUser));
    //     } else {
    //       emit(CurrentUserError(editCurrentUser.message));
    //     }
    //   } on NoInternetException catch (_) {
    //     emit(CurrentUserNoInternet("No Internet Connection"));
    //   } catch (e) {
    //     emit(CurrentUserError(e.toString()));
    //   }
    // });
  }
}
