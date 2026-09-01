import 'package:mero_din_app/features/teamMembers/domain/entities/member_entity.dart';

abstract class MemberRepository {
  Future<List<Member>> getMembers(int teamId);
}
