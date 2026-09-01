import 'package:mero_din_app/features/profile/domain/enitities/current_user_entity.dart';

abstract class CurrentUserEvent {}

class LoadCurrentUser extends CurrentUserEvent {}

class EditCurrentUser extends CurrentUserEvent {
  final CurrentUserEntity currentUserEntity;
  EditCurrentUser({required this.currentUserEntity});
}
