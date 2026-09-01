// data/repositories/member_repository_impl.dart
import 'package:mero_din_app/features/teamMembers/data/datasource/members_remote_datasource.dart';
import 'package:mero_din_app/features/teamMembers/domain/entities/member_entity.dart';

import '../../domain/repositories/member_repository.dart';

class MemberRepositoryImpl implements MemberRepository {
  final MemberRemoteDataSource remoteDataSource;

  MemberRepositoryImpl(this.remoteDataSource);

  @override
  Future<List<Member>> getMembers(int teamId) async {
    final models = await remoteDataSource.getMembers(teamId);
    // convert model to entity
    return models.map((e) => e.toEntity()).toList();
  }
}
