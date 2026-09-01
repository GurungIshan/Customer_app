import 'package:mero_din_app/core/network/api_response.dart';

import '../enitities/current_user_entity.dart';

abstract class UserRepository {
  Future<CurrentUserEntity> fetchCurrentUser();
  Future<ApiResponse<void>> editCurrentUser(CurrentUserEntity updatedUser);
}
