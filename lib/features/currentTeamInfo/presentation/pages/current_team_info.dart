import 'package:auto_route/auto_route.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mero_din_app/core/constants/api_constants.dart';
import 'package:mero_din_app/core/router/app_router.dart';
import 'package:mero_din_app/core/theme/app_theme.dart';
import 'package:mero_din_app/features/currentTeamInfo/presentation/bloc/current_team/current_team_info_bloc.dart';
import 'package:mero_din_app/features/currentTeamInfo/presentation/bloc/current_team/current_team_info_event.dart';
import 'package:mero_din_app/features/currentTeamInfo/presentation/bloc/current_team/current_team_info_state.dart';
import 'package:mero_din_app/features/teamInfo/domain/entities/team_info_entities.dart';
import 'package:mero_din_app/features/teamInfo/presentation/bloc/team_info_bloc.dart';
import 'package:mero_din_app/features/teamInfo/presentation/bloc/team_info_event.dart';
import 'package:mero_din_app/features/teamInfo/presentation/bloc/team_info_state.dart';
import 'package:mero_din_app/features/teamInfo/presentation/widgets/add_team.dart';
import '../../../../core/common/widgets/no_internet_widget.dart';

class CurrentTeamInfoScreen extends StatefulWidget {
  const CurrentTeamInfoScreen({super.key});

  @override
  State<CurrentTeamInfoScreen> createState() => _CurrentTeamInfoScreenState();
}

class _CurrentTeamInfoScreenState extends State<CurrentTeamInfoScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _fabController;

  @override
  void initState() {
    super.initState();
    _fabController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);

    context.read<CurrentTeamInfoBloc>().add(LoadCurrentTeamInfo());
  }

  @override
  void dispose() {
    _fabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final gradientColors = Theme.of(context).extension<AppGradientColors>()!;
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [gradientColors.topColor, gradientColors.bottomColor],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        title: const Text(
          "My Team Info",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
            letterSpacing: 0.5,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {
              addTeamInfoBottomSheet(context, null, (name, code, image) {
                final data = TeamInfoEntity(
                  teamInfoId: 0,
                  teamInfoName: name,
                  teamInfoCode: code,
                  teamInfoimage: image,
                  updateKey: "",
                  recordStatus: 1,
                );
                context.read<TeamInfoBloc>().add(AddTeamInfo(data));
              });
            },
            icon: Icon(Icons.add),
          ),
        ],
      ),

      // floatingActionButton: ScaleTransition(
      //   scale: Tween(begin: 0.95, end: 1.05).animate(
      //     CurvedAnimation(parent: _fabController, curve: Curves.easeInOut),
      //   ),
      //   child: FloatingActionButton(
      //     backgroundColor: Colors.green.shade700,
      //     onPressed: () {
      //       // addTeamInfoBottomSheet(context, null, (name, code) {
      //       //   final data = TeamInfoEntity(
      //       //     teamInfoId: 0,
      //       //     teamInfoName: name,
      //       //     teamInfoCode: code,
      //       //     teamInfoimage: code,
      //       //     updateKey: "",
      //       //     recordStatus: 1,
      //       //   );
      //       //   context.read<TeamInfoBloc>().add(AddTeamInfo(data));
      //       // });
      //     },
      //     child: const Icon(Icons.add, color: Colors.white, size: 30),
      //   ),
      // ),
      body: BlocListener<TeamInfoBloc, TeamInfoState>(
        listener: (context, state) {
          if (state is TeamInfoSuccess) {
            context.read<CurrentTeamInfoBloc>().add(LoadCurrentTeamInfo());
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text("Team Info added successfully!"),
                backgroundColor: Colors.green,
              ),
            );
          }
        },
        child: BlocBuilder<CurrentTeamInfoBloc, CurrentTeamInfoState>(
          builder: (context, state) {
            if (state is CurrentTeamInfoLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state is CurrentTeamInfoLoaded) {
              final teams = state.teamInfo;

              if (teams.isEmpty) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.group_outlined,
                        size: 80,
                        color: Colors.grey.shade400,
                      ),
                      const SizedBox(height: 12),
                      Text(
                        "No Teams Yet",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.grey.shade600,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        "Tap the + button to create your first team!",
                        style: TextStyle(color: Colors.grey.shade500),
                      ),
                    ],
                  ),
                );
              }

              return ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: teams.length,
                itemBuilder: (context, index) {
                  final team = teams[index];
                  return AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    margin: const EdgeInsets.symmetric(vertical: 8),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      gradient: LinearGradient(
                        colors: [
                          Colors.white,
                          const Color.fromARGB(
                            255,
                            255,
                            255,
                            255,
                          ).withOpacity(0.6),
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.15),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: ListTile(
                      contentPadding: const EdgeInsets.all(16),
                      leading: ClipOval(
                        child: CachedNetworkImage(
                          imageUrl: "${ApiConstants.baseUrl}${team.teamImage}",
                          width: 60,
                          height: 60,
                          fit: BoxFit.cover,
                          placeholder: (context, url) => SizedBox(
                            width: 60,
                            height: 60,
                            child: const Center(
                              child: CircularProgressIndicator(strokeWidth: 2),
                            ),
                          ),
                          errorWidget: (context, url, error) => CircleAvatar(
                            radius: 60,
                            backgroundColor: Colors.blue,
                            child: const Icon(
                              Icons.groups,
                              color: Colors.white,
                              size: 16,
                            ),
                          ),
                        ),
                      ),
                      title: Padding(
                        padding: const EdgeInsets.only(bottom: 5.0),
                        child: Text(
                          team.teamName,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontFamily: 'Roboto',
                            fontSize: 18,
                            color: Colors.black87,
                          ),
                        ),
                      ),
                      subtitle: Text(
                        "Code: ${team.teamCode}",
                        style: const TextStyle(
                          fontSize: 14,
                          color: Color.fromARGB(255, 146, 143, 143),
                        ),
                      ),

                      trailing: IntrinsicWidth(
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            // Status with icon and text
                            if (team.statusName.toLowerCase() == 'active') ...[
                              const Icon(
                                Icons.check_circle,
                                color: Colors.green,
                                size: 18,
                              ),
                              const SizedBox(width: 6),
                              const Text(
                                'Active',
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.green,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ] else if (team.statusName.toLowerCase() ==
                                'inactive') ...[
                              const Icon(
                                Icons.remove_circle,
                                color: Colors.red,
                                size: 18,
                              ),
                              const SizedBox(width: 6),
                              const Text(
                                'Inactive',
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.red,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ] else
                              Flexible(
                                child: Text(
                                  team.statusName,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontSize: 14,
                                    color: Color.fromARGB(137, 0, 0, 0),
                                  ),
                                ),
                              ),

                            const SizedBox(width: 15),

                            GestureDetector(
                              onTap: () async {
                                final result = await context.router.push(
                                  TeamMemberDetailRoute(teamMember: team),
                                );

                                if (result == true) {
                                  if (!context.mounted) return;
                                  context.read<CurrentTeamInfoBloc>().add(
                                    LoadCurrentTeamInfo(),
                                  );
                                }
                              },
                              child: const Icon(
                                Icons.arrow_forward_ios,
                                color: Color.fromARGB(255, 113, 113, 113),
                                size: 16,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              );
            }

            if (state is CurrentTeamInfoNoInternet) {
              return const NoInternetWidget();
            }

            if (state is CurrentTeamInfoError) {
              return Center(
                child: Text(
                  state.message,
                  style: const TextStyle(color: Colors.red),
                ),
              );
            }

            return const Center(child: Text("Something went wrong"));
          },
        ),
      ),
    );
  }
}
