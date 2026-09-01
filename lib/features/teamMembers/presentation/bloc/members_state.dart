import 'package:mero_din_app/features/teamMembers/domain/entities/member_entity.dart';

abstract class MemberState {}

class MemberInitial extends MemberState {}

class MemberLoading extends MemberState {}

class MemberLoaded extends MemberState {
  final List<Member> members;
  MemberLoaded(this.members);
}

class MemberError extends MemberState {
  final String message;
  MemberError(this.message);
}
