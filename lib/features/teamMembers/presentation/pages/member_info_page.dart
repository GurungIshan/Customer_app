import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mero_din_app/core/theme/app_theme.dart';
import 'package:mero_din_app/core/utils/drawer.dart';
import 'package:mero_din_app/features/currentTeamInfo/domain/entities/current_team_info_entity.dart';
import 'package:mero_din_app/features/currentTeamInfo/presentation/pages/add_member_page.dart';
import 'package:mero_din_app/features/teamMembers/presentation/bloc/members_bloc.dart';
import 'package:mero_din_app/features/teamMembers/presentation/bloc/members_event.dart';
import 'package:mero_din_app/features/teamMembers/presentation/bloc/members_state.dart';

@RoutePage()
class MembersInfoPage extends StatefulWidget {
  const MembersInfoPage({super.key, required this.teamMember});
  final CurrentTeamInfoEntity teamMember;

  @override
  State<MembersInfoPage> createState() => _MembersInfoPageState();
}

class _MembersInfoPageState extends State<MembersInfoPage> {
  @override
  void initState() {
    super.initState();
    context.read<MemberBloc>().add(FetchMembers(widget.teamMember.teamInfoID));
  }

  @override
  Widget build(BuildContext context) {
    final gradientColors = Theme.of(context).extension<AppGradientColors>()!;
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),
      appBar: AppBar(
        elevation: 4,
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [gradientColors.secondaryBottom],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        title: const Text(
          'Team Members',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            letterSpacing: 0.5,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            tooltip: "Add Member",
            onPressed: () {
              showModalBottomSheet(
                context: context,
                isScrollControlled: true,
                backgroundColor: Colors.transparent,
                builder: (ctx) {
                  return Container(
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(25),
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black26,
                          offset: Offset(0, -3),
                          blurRadius: 10,
                        ),
                      ],
                    ),
                    child: AddTeamMemberBottomSheet(
                      teamId: widget.teamMember.teamInfoID,
                      parentContext: context,
                      onSuccess: () {
                        context.read<MemberBloc>().add(
                          FetchMembers(widget.teamMember.teamInfoID),
                        );
                      },
                    ),
                  );
                },
              );
            },
            icon: const Icon(Icons.add, color: Colors.white),
          ),
        ],
      ),
      drawer: AppDrawer(currentTeamInfo: widget.teamMember),
      body: BlocBuilder<MemberBloc, MemberState>(
        builder: (context, state) {
          if (state is MemberLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is MemberLoaded) {
            final members = state.members;

            if (members.isEmpty) {
              return const Center(
                child: Text(
                  'No members added yet!',
                  style: TextStyle(fontSize: 16, color: Colors.black54),
                ),
              );
            }

            return ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              itemCount: members.length,
              separatorBuilder: (_, __) => const SizedBox(height: 10),
              itemBuilder: (context, index) {
                final member = members[index];
                return Card(
                  elevation: 3,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(
                      vertical: 8,
                      horizontal: 15,
                    ),
                    leading: CircleAvatar(
                      backgroundColor: Colors.blueAccent.shade100,
                      child: Text(
                        member.userId.toString(),
                        style: const TextStyle(color: Colors.white),
                      ),
                    ),
                    title: Text(
                      'User ID: ${member.userId}',
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                      ),
                    ),
                    subtitle: Text(
                      'Role: ${member.role}',
                      style: const TextStyle(
                        color: Colors.black54,
                        fontSize: 12,
                      ),
                    ),
                    // trailing: IconButton(
                    //   icon: const Icon(
                    //     Icons.delete_outline,
                    //     color: Colors.redAccent,
                    //   ),
                    //   onPressed: () {
                    //
                    //   },
                    // ),
                  ),
                );
              },
            );
          } else if (state is MemberError) {
            return Center(
              child: Text(
                state.message,
                style: const TextStyle(color: Colors.redAccent, fontSize: 16),
              ),
            );
          }
          return const SizedBox.shrink();
        },
      ),

      // Floating action button alternative (if you prefer floating instead of icon)
      // floatingActionButton: FloatingActionButton(
      //   backgroundColor: const Color.fromARGB(255, 90, 143, 208),
      //   onPressed: () {
      //     showModalBottomSheet(
      //       context: context,
      //       isScrollControlled: true,
      //       backgroundColor: Colors.transparent,
      //       builder: (context) {
      //         return Container(
      //           decoration: const BoxDecoration(
      //             color: Colors.white,
      //             borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
      //             boxShadow: [
      //               BoxShadow(
      //                 color: Colors.black26,
      //                 offset: Offset(0, -3),
      //                 blurRadius: 10,
      //               ),
      //             ],
      //           ),
      //           child: AddTeamMemberBottomSheet(teamId: widget.teamID),
      //         );
      //       },
      //     );
      //   },
      //   child: const Icon(Icons.add),
      // ),
    );
  }
}
