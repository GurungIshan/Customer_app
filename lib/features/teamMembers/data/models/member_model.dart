// data/models/member_model.dart

import 'package:mero_din_app/features/teamMembers/domain/entities/member_entity.dart';

class MemberModel extends Member {
  MemberModel({
    required super.id,
    required super.teamInfoId,
    required super.userId,
    required super.role,
  });

  factory MemberModel.fromJson(Map<String, dynamic> json) {
    return MemberModel(
      id: json['id'],
      teamInfoId: json['teamInfoId'],
      userId: json['userId'],
      role: json['role'],
    );
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'teamInfoId': teamInfoId, 'userId': userId, 'role': role};
  }

  Member toEntity() =>
      Member(id: id, teamInfoId: teamInfoId, userId: userId, role: role);
}
