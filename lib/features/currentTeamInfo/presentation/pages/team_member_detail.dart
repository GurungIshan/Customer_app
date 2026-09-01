import 'package:auto_route/auto_route.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mero_din_app/core/constants/api_constants.dart';
import 'package:mero_din_app/core/theme/app_theme.dart';
import 'package:mero_din_app/features/currentTeamInfo/domain/entities/current_team_info_entity.dart';
import 'package:mero_din_app/features/currentTeamInfo/presentation/bloc/bloc/approve_team_bloc.dart';
import 'package:mero_din_app/features/currentTeamInfo/presentation/bloc/bloc/approve_team_event.dart';
import 'package:mero_din_app/features/currentTeamInfo/presentation/bloc/bloc/approve_team_state.dart';
import 'package:mero_din_app/features/currentTeamInfo/presentation/bloc/current_team/current_team_info_bloc.dart';
import 'package:mero_din_app/features/currentTeamInfo/presentation/bloc/current_team/current_team_info_event.dart';
import 'package:mero_din_app/features/teamInfo/domain/entities/team_info_entities.dart';
import 'package:mero_din_app/features/teamInfo/presentation/bloc/team_info_bloc.dart';
import 'package:mero_din_app/features/teamInfo/presentation/bloc/team_info_event.dart';
import 'package:mero_din_app/features/teamInfo/presentation/widgets/add_team.dart';
import 'package:mero_din_app/features/teamMembers/presentation/pages/member_info_page.dart';

@RoutePage()
class TeamMemberDetailPage extends StatefulWidget {
  final CurrentTeamInfoEntity teamMember;

  const TeamMemberDetailPage({super.key, required this.teamMember});

  @override
  State<TeamMemberDetailPage> createState() => _TeamMemberDetailPageState();
}

class _TeamMemberDetailPageState extends State<TeamMemberDetailPage> {
  late String _currentStatus;
  late int _currentRecordStatus;

  @override
  void initState() {
    super.initState();
    _currentStatus = widget.teamMember.statusName;
    _currentRecordStatus = widget.teamMember.recordStatus;
  }

  Color _statusColor(String status) {
    switch (status) {
      case 'Approved':
      case 'Active':
        return Colors.green;
      case 'Pending':
        return Colors.orange;
      case 'Rejected':
      case 'Inactive':
        return Colors.red;
      default:
        return const Color.fromARGB(255, 204, 163, 163);
    }
  }

  void _performAction(int action, String newStatus, int newRecordStatus) {
    context.read<ApproveTeamBloc>().add(
      ApproveTeamAction(teamId: widget.teamMember.id, action: action),
    );

    setState(() {
      _currentStatus = newStatus;
      _currentRecordStatus = newRecordStatus;
    });
  }

  @override
  Widget build(BuildContext context) {
    final team = widget.teamMember;
    final gradientColors = Theme.of(context).extension<AppGradientColors>()!;

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: Text(team.teamName),
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [gradientColors.topColor, gradientColors.bottomColor],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        elevation: 0,
        actions: [
          _currentStatus.toLowerCase() == 'active'
              ? IconButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            MembersInfoPage(teamMember: widget.teamMember),
                      ),
                    );
                  },
                  icon: Icon(Icons.group),
                )
              : Container(),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              // Avatar & Status Badge
              Stack(
                alignment: Alignment.bottomRight,
                children: [
                  // CircleAvatar(
                  //   radius: 70,
                  //   backgroundImage: NetworkImage(team.teamImage),
                  //   onBackgroundImageError: (_, __) {},
                  // ),
                  ClipOval(
                    child: CachedNetworkImage(
                      imageUrl: "${ApiConstants.baseUrl}${team.teamImage}",
                      width: 160,
                      height: 160,
                      fit: BoxFit.cover,
                      placeholder: (context, url) => SizedBox(
                        width: 160,
                        height: 160,
                        child: const Center(
                          child: CircularProgressIndicator(strokeWidth: 2),
                        ),
                      ),
                      errorWidget: (context, url, error) => CircleAvatar(
                        radius: 160,
                        backgroundColor: Colors.blue,
                        child: const Icon(
                          Icons.groups,
                          color: Colors.white,
                          size: 90,
                        ),
                      ),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: _statusColor(_currentStatus),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          _currentStatus.toLowerCase() == 'active'
                              ? Icons
                                    .check_circle // active icon
                              : Icons.remove_circle, // inactive icon
                          color: Colors.white,
                          size: 16,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          _currentStatus,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              _currentStatus.toLowerCase() == 'active'
                  ? OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: Colors.blue, width: 2.0),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      onPressed: () {
                        final TeamInfoEntity teamInfoEntity = TeamInfoEntity(
                          teamInfoId: team.teamInfoID,
                          teamInfoName: team.teamName,
                          teamInfoCode: team.teamCode,
                          teamInfoimage: team.teamImage,
                          updateKey: team.updateKey,
                          recordStatus: team.recordStatus,
                        );
                        addTeamInfoBottomSheet(context, teamInfoEntity, (
                          name,
                          code,
                          image,
                        ) {
                          final data = TeamInfoEntity(
                            teamInfoId: team.teamInfoID,
                            teamInfoName: name,
                            teamInfoCode: code,
                            teamInfoimage: image,
                            updateKey: team.updateKey,
                            recordStatus: team.recordStatus,
                          );
                          context.read<TeamInfoBloc>().add(
                            UpdateTeamInfo(data),
                          );
                          Navigator.pop(context);
                          Navigator.pop(context, true);
                        });
                      },
                      child: Text(
                        "Edit",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    )
                  : SizedBox.square(),
              // Info Card
              Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                elevation: 8,
                shadowColor: Colors.grey.withOpacity(0.3),
                color: Colors.white,
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          const Icon(Icons.group, color: Colors.blue, size: 22),
                          const SizedBox(width: 12),
                          Text(
                            'Team Name',
                            style: const TextStyle(
                              fontWeight: FontWeight.w600,
                              color: Colors.black54,
                              fontSize: 16,
                            ),
                          ),
                          const Spacer(),
                          Text(
                            team.teamName,
                            style: const TextStyle(
                              fontWeight: FontWeight.w500,
                              fontSize: 16,
                              color: Colors.black87,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 22),
                      Row(
                        children: [
                          const Icon(Icons.code, color: Colors.green, size: 22),
                          const SizedBox(width: 12),
                          Text(
                            'Team Code',
                            style: const TextStyle(
                              fontWeight: FontWeight.w600,
                              color: Colors.black54,
                              fontSize: 16,
                            ),
                          ),
                          const Spacer(),
                          Text(
                            team.teamCode,
                            style: const TextStyle(
                              fontWeight: FontWeight.w500,
                              fontSize: 16,
                              color: Colors.black87,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 22),
                      Row(
                        children: [
                          const Icon(
                            Icons.person,
                            color: Colors.orange,
                            size: 22,
                          ),
                          const SizedBox(width: 12),
                          Text(
                            'User ID',
                            style: const TextStyle(
                              fontWeight: FontWeight.w600,
                              color: Colors.black54,
                              fontSize: 16,
                            ),
                          ),
                          const Spacer(),
                          Text(
                            team.userID.toString(),
                            style: const TextStyle(
                              fontWeight: FontWeight.w500,
                              fontSize: 16,
                              color: Colors.black87,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 22),
                      Row(
                        children: [
                          const Icon(
                            Icons.badge,
                            color: Colors.purple,
                            size: 22,
                          ),
                          const SizedBox(width: 12),
                          Text(
                            'Role',
                            style: const TextStyle(
                              fontWeight: FontWeight.w600,
                              color: Colors.black54,
                              fontSize: 16,
                            ),
                          ),
                          const Spacer(),
                          Text(
                            _roleText(team.role),
                            style: const TextStyle(
                              fontWeight: FontWeight.w500,
                              fontSize: 16,
                              color: Colors.black87,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 22),
                      Row(
                        children: [
                          const Icon(
                            Icons.check_circle_outline,
                            color: Colors.teal,
                            size: 22,
                          ),
                          const SizedBox(width: 12),
                          Text(
                            'Record Status',
                            style: const TextStyle(
                              fontWeight: FontWeight.w600,
                              color: Colors.black54,
                              fontSize: 16,
                            ),
                          ),
                          const Spacer(),
                          Text(
                            _currentRecordStatus.toString(),
                            style: const TextStyle(
                              fontWeight: FontWeight.w500,
                              fontSize: 16,
                              color: Colors.black87,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 20),

              BlocConsumer<ApproveTeamBloc, ApproveTeamState>(
                listener: (context, state) {
                  if (state is ApproveTeamSuccess) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        backgroundColor: Colors.green,
                        content: Text(state.message),
                      ),
                    );
                    context.read<CurrentTeamInfoBloc>().add(
                      LoadCurrentTeamInfo(),
                    );

                    Navigator.pop(context, true);
                  } else if (state is ApproveTeamError) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        backgroundColor: Colors.red,
                        content: Text(state.message),
                      ),
                    );
                  }
                },
                builder: (context, state) {
                  if (state is ApproveTeamLoading) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  return Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: _buildActionButtons(),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  List<Widget> _buildActionButtons() {
    List<Widget> buttons = [];

    if (_currentStatus == 'Pending') {
      buttons.add(_actionButton('Approve', Colors.green, 'Active', 1, 1));
      buttons.add(_actionButton('Reject', Colors.red, 'Rejected', -2, -2));
    } else if (_currentStatus == 'Active' || _currentStatus == 'Approved') {
      buttons.add(_actionButton('Delete', Colors.red, 'Inactive', 2, 2));
    } else if (_currentStatus == 'Rejected' || _currentStatus == 'Inactive') {
      buttons.add(_actionButton('Approve', Colors.green, 'Active', 1, 1));
    }

    return buttons;
  }

  Widget _actionButton(
    String label,
    Color color,
    String newStatus,
    int newRecordStatus,
    int action,
  ) {
    return Expanded(
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          padding: const EdgeInsets.symmetric(vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        onPressed: () => _performAction(action, newStatus, newRecordStatus),
        child: Text(
          label,
          style: const TextStyle(fontSize: 16, color: Colors.white),
        ),
      ),
    );
  }

  Widget _buildDetailRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: const TextStyle(fontSize: 16),
            ),
          ),
        ],
      ),
    );
  }

  String _roleText(int role) {
    switch (role) {
      case 1:
        return 'Super Admin';
      case 2:
        return 'Admin';
      case 3:
        return 'Member';
      default:
        return 'Unknown';
    }
  }
}
