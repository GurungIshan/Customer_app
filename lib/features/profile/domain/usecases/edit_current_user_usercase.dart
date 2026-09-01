import 'package:mero_din_app/core/network/api_response.dart';
import 'package:mero_din_app/features/profile/domain/enitities/current_user_entity.dart';
import 'package:mero_din_app/features/profile/domain/repositories/user_respository.dart';

class EditCurrentUserUsercase {
  final UserRepository repository;

  EditCurrentUserUsercase(this.repository);
  Future<ApiResponse<void>> call(CurrentUserEntity currentuser) =>
      repository.editCurrentUser(currentuser);
}
