import 'package:mero_din_app/features/teamMembers/domain/entities/member_entity.dart';

import '../repositories/member_repository.dart';

class GetMembersUseCase {
  final MemberRepository repository;

  GetMembersUseCase(this.repository);

  Future<List<Member>> call(int teamId) async {
    return await repository.getMembers(teamId);
  }
}
