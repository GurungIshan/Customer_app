abstract class MemberEvent {}

class FetchMembers extends MemberEvent {
  final int teamId;
  FetchMembers(this.teamId);
}
