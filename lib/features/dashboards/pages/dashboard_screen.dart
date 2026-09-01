import 'dart:async';
import 'package:auto_route/auto_route.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mero_din_app/core/constants/api_constants.dart';
import 'package:mero_din_app/core/router/app_router.dart';
import 'package:mero_din_app/core/common/widgets/no_internet_widget.dart';
import 'package:mero_din_app/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:mero_din_app/features/auth/presentation/bloc/auth_event.dart';
import 'package:mero_din_app/features/auth/presentation/bloc/auth_state.dart';
import 'package:mero_din_app/features/currentTeamInfo/presentation/bloc/current_team/current_team_info_bloc.dart';
import 'package:mero_din_app/features/currentTeamInfo/presentation/bloc/current_team/current_team_info_event.dart';
import 'package:mero_din_app/features/currentTeamInfo/presentation/bloc/current_team/current_team_info_state.dart';
import 'package:mero_din_app/features/currentTeamInfo/presentation/pages/current_team_info.dart';
import 'package:mero_din_app/features/currentTeamInfo/presentation/pages/team_member_detail.dart';
import 'package:mero_din_app/features/profile/presentation/bloc/current_user_bloc.dart';
import 'package:mero_din_app/features/profile/presentation/bloc/current_user_event.dart';
import 'package:mero_din_app/features/profile/presentation/widgets/current_user_avatar.dart';
import 'package:mero_din_app/features/teamInfo/presentation/bloc/team_info_state.dart';
import 'package:nepali_utils/nepali_utils.dart';
import 'package:shared_preferences/shared_preferences.dart';

@RoutePage()
class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  late String _nepaliDateTime = '';
  Timer? _timer;
  String userName = "";
  @override
  void initState() {
    super.initState();
    _loadUserName();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      context.read<CurrentTeamInfoBloc>().add(LoadCurrentTeamInfo());
      context.read<CurrentUserBloc>().add(LoadCurrentUser());

      // context.read<StandardDateBloc>().add(FetchStandardDates());
    });

    _updateNepaliDateTime();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      _updateNepaliDateTime();
    });
  }

  Future<void> _loadUserName() async {
    final prefs = await SharedPreferences.getInstance();
    userName = prefs.getString('user_name') ?? "";
  }

  void _updateNepaliDateTime() {
    final now = DateTime.now();
    final nepaliNow = NepaliDateTime.fromDateTime(now);

    final month = _getNepaliMonthName(nepaliNow.month);
    final day = _convertToNepaliNumber(nepaliNow.day);
    final hour = _convertToNepaliNumber(
      nepaliNow.hour % 12 == 0 ? 12 : nepaliNow.hour % 12,
    );
    final minute = _convertToNepaliNumber(
      nepaliNow.minute.toString().padLeft(2, '0'),
    );
    final period = nepaliNow.hour >= 12 ? 'अपराह्न' : 'पूर्वाह्न';

    setState(() {
      _nepaliDateTime = "$month $day, $hour:$minute $period";
    });
  }

  // Convert English numbers to Nepali numbers
  String _convertToNepaliNumber(dynamic input) {
    final Map<String, String> nepaliDigits = {
      '0': '०',
      '1': '१',
      '2': '२',
      '3': '३',
      '4': '४',
      '5': '५',
      '6': '६',
      '7': '७',
      '8': '८',
      '9': '९',
    };

    return input.toString().split('').map((e) => nepaliDigits[e] ?? e).join();
  }

  String _getNepaliMonthName(int month) {
    switch (month) {
      case 1:
        return "बैशाख";
      case 2:
        return "जेठ";
      case 3:
        return "असार";
      case 4:
        return "साउन";
      case 5:
        return "भदौ";
      case 6:
        return "असोज";
      case 7:
        return "कार्तिक";
      case 8:
        return "मंसिर";
      case 9:
        return "पौष";
      case 10:
        return "माघ";
      case 11:
        return "फागुन";
      case 12:
        return "चैत";
      default:
        return "";
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: () async {
        context.read<CurrentTeamInfoBloc>().add(LoadCurrentTeamInfo());
        await Future.delayed(const Duration(seconds: 1));
      },
      child: Scaffold(
        backgroundColor: Colors.grey[50],
        body: BlocListener<AuthBloc, AuthState>(
          listener: (context, state) {
            if (state is Unauthenticated) {
              // Navigator.pushReplacement(
              //   context,
              //   MaterialPageRoute(builder: (_) => const LoginPage()),
              // );
              context.router.replace(LoginRoute());
            }
          },
          child: CustomScrollView(
            slivers: [
              SliverAppBar(
                automaticallyImplyLeading: false,
                pinned: true,
                expandedHeight:
                    MediaQuery.of(context).size.height *
                    0.3, // Slightly taller for better proportions
                backgroundColor: const Color.fromARGB(255, 157, 183, 97),
                flexibleSpace: FlexibleSpaceBar(
                  background: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          const Color.fromARGB(
                            255,
                            90,
                            143,
                            208,
                          ).withOpacity(0.9),
                          const Color.fromARGB(
                            255,
                            79,
                            79,
                            123,
                          ).withOpacity(0.95),
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        stops: [0.0, 0.8],
                      ),
                    ),
                    padding: const EdgeInsets.only(
                      top: 60, // More top padding for better balance
                      left: 28,
                      right: 28,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Avatar with smooth shadow
                        Container(
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.2),
                                blurRadius: 12,
                                offset: Offset(0, 4),
                              ),
                            ],
                          ),
                          child: CurrentUserAvatar(
                            radius: 56,
                          ), // Slightly larger
                        ),
                        SizedBox(height: 26), // Increased spacing
                        // Welcome text with subtle animation
                        AnimatedOpacity(
                          opacity: 1,
                          duration: Duration(milliseconds: 500),
                          child: const Text(
                            "तपाईलाई स्वागत छ",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                              letterSpacing: 0.5,
                            ),
                          ),
                        ),
                        const SizedBox(height: 6), // Tighter spacing
                        // Username with improved gradient
                        Text(
                          userName.toUpperCase(),
                          style: Theme.of(context).textTheme.headlineMedium
                              ?.copyWith(
                                fontSize: 28, // More prominent
                                fontWeight: FontWeight.w700,
                                height: 1.2,
                                letterSpacing: 1.5,
                                foreground: Paint()
                                  ..shader =
                                      LinearGradient(
                                        colors: [
                                          Colors.white.withOpacity(0.95),
                                          Colors.white.withOpacity(0.8),
                                        ],
                                        stops: [0.0, 1.0],
                                      ).createShader(
                                        const Rect.fromLTWH(
                                          0.0,
                                          0.0,
                                          200.0,
                                          70.0,
                                        ),
                                      ),
                                shadows: const [
                                  Shadow(
                                    offset: Offset(0, 2),
                                    blurRadius: 8,
                                    color: Colors.black38,
                                  ),
                                ],
                              ),
                          overflow: TextOverflow.ellipsis,
                          maxLines: 1,
                        ),
                        const SizedBox(height: 8),
                        // Date with improved styling
                        AnimatedOpacity(
                          opacity: 1,
                          duration: Duration(milliseconds: 700),
                          child: Text(
                            _nepaliDateTime,
                            style: const TextStyle(
                              color: Color.fromARGB(255, 255, 255, 255),
                              fontSize: 16,
                              fontWeight: FontWeight.w400,
                              letterSpacing: 0.8,
                              height: 1.4,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                actions: [
                  // Logout button with better styling
                  Container(
                    margin: const EdgeInsets.only(right: 12),
                    decoration: BoxDecoration(shape: BoxShape.circle),
                    child: IconButton(
                      icon: Icon(Icons.logout, color: Colors.white),
                      onPressed: _showLogoutDialog,
                      tooltip: 'Logout',
                      style: IconButton.styleFrom(
                        backgroundColor: Colors.white.withOpacity(0.1),
                        shape: CircleBorder(),
                      ),
                    ),
                  ),
                ],
              ),

              // Main content
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      // Create Team Button
                      // ElevatedButton.icon(
                      //   onPressed: () {
                      //     addTeamInfoBottomSheet(context, null, (name, code) {
                      //       final data = TeamInfoEntity(
                      //         teamInfoId: 0,
                      //         teamInfoName: name,
                      //         teamInfoCode: code,
                      //         teamInfoimage: code,
                      //         updateKey: "",
                      //         recordStatus: 1,
                      //       );
                      //       context.read<TeamInfoBloc>().add(AddTeamInfo(data));
                      //     });
                      //   },
                      //   icon: const Icon(Icons.add_circle_outline_rounded),
                      //   label: const Text("Create New Team"),
                      //   style: ElevatedButton.styleFrom(
                      //     backgroundColor: Colors.green.shade600,
                      //     minimumSize: const Size(double.infinity, 48),
                      //     shape: RoundedRectangleBorder(
                      //       borderRadius: BorderRadius.circular(12),
                      //     ),
                      //     elevation: 3,
                      //   ),
                      // ),
                      // const SizedBox(height: 24),
                      // ElevatedButton.icon(
                      //   onPressed: () {
                      //     Navigator.push(
                      //       context,
                      //       MaterialPageRoute(
                      //         builder: (context) => const AddTeamMemberPage(),
                      //       ),
                      //     );
                      //   },
                      //   icon: const Icon(Icons.person_add_alt_1),
                      //   label: const Text("Add New Member"),
                      //   style: ElevatedButton.styleFrom(
                      //     backgroundColor: Colors.blue.shade600,
                      //     minimumSize: const Size(double.infinity, 48),
                      //     shape: RoundedRectangleBorder(
                      //       borderRadius: BorderRadius.circular(12),
                      //     ),
                      //     elevation: 3,
                      //   ),
                      // ),
                      // const SizedBox(height: 24),
                      // // Teams section
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 26,
                            ),
                            child: Text(
                              "My Teams",
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: const Color.fromARGB(255, 63, 61, 126),
                              ),
                            ),
                          ),
                          InkWell(
                            borderRadius: BorderRadius.circular(30),
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      const CurrentTeamInfoScreen(),
                                ),
                              );
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 14,
                                vertical: 8,
                              ),
                              decoration: BoxDecoration(
                                color: const Color.fromARGB(
                                  255,
                                  112,
                                  106,
                                  226,
                                ).withOpacity(0.2),
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(
                                  color: const Color.fromARGB(
                                    255,
                                    255,
                                    255,
                                    255,
                                  ).withOpacity(0.3),
                                ),
                              ),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: const [
                                  Icon(
                                    Icons.groups_2_outlined,
                                    color: Color.fromARGB(255, 80, 76, 153),
                                    size: 26,
                                  ),
                                  SizedBox(height: 2),
                                  Text(
                                    'My Team',
                                    style: TextStyle(
                                      color: Color.fromARGB(255, 80, 76, 153),
                                      fontWeight: FontWeight.bold,
                                      fontSize: 14,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                      // const Divider(height: 24),

                      // Team list
                      BlocBuilder<CurrentTeamInfoBloc, CurrentTeamInfoState>(
                        builder: (context, state) {
                          if (state is TeamInfoLoading) {
                            return const Padding(
                              padding: EdgeInsets.only(top: 10),
                              child: Center(child: CircularProgressIndicator()),
                            );
                          } else if (state is CurrentTeamInfoLoaded) {
                            final teams = state.teamInfo;

                            if (teams.isEmpty) {
                              return Padding(
                                padding: const EdgeInsets.only(top: 10),
                                child: Column(
                                  children: [
                                    // Image.asset(
                                    //   'assets/images/no_team.png',
                                    //   height: 150,
                                    // ),
                                    // const SizedBox(height: 16),
                                    const Text(
                                      "No teams yet",
                                      style: TextStyle(
                                        fontSize: 16,
                                        color: Colors.grey,
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            }

                            return ListView.builder(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemCount: teams.length,
                              itemBuilder: (context, index) {
                                final team = teams[index];
                                return AnimatedContainer(
                                  duration: const Duration(milliseconds: 300),
                                  curve: Curves.easeInOut,
                                  child: Card(
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    elevation: 2,
                                    shadowColor: Color.fromARGB(255, 0, 0, 0),
                                    margin: const EdgeInsets.symmetric(
                                      vertical: 12,
                                    ),
                                    child: ListTile(
                                      onTap: () {
                                        if (team.statusName == "Active") {
                                          // Navigator.push(
                                          //   context,
                                          //   MaterialPageRoute(
                                          //     builder: (context) =>
                                          //         CalenderNavigationBar(
                                          //           currentTeamInfo: team,
                                          //         ),
                                          //   ),
                                          // );
                                          context.router.push(
                                            CalenderNavigationRoute(
                                              currentTeamInfo: team,
                                            ),
                                          );
                                        } else {
                                          Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                              builder: (context) =>
                                                  TeamMemberDetailPage(
                                                    teamMember: team,
                                                  ),
                                            ),
                                          );
                                        }
                                      },
                                      contentPadding:
                                          const EdgeInsets.symmetric(
                                            horizontal: 20,
                                            vertical: 14,
                                          ),
                                      leading: ClipOval(
                                        child: CachedNetworkImage(
                                          imageUrl:
                                              "${ApiConstants.baseUrl}${team.teamImage}",
                                          width: 60,
                                          height: 60,
                                          fit: BoxFit.cover,
                                          placeholder: (context, url) =>
                                              SizedBox(
                                                width: 60,
                                                height: 60,
                                                child: const Center(
                                                  child:
                                                      CircularProgressIndicator(
                                                        strokeWidth: 2,
                                                      ),
                                                ),
                                              ),
                                          errorWidget: (context, url, error) =>
                                              CircleAvatar(
                                                radius: 60,
                                                backgroundColor:
                                                    const Color.fromARGB(
                                                      255,
                                                      126,
                                                      112,
                                                      255,
                                                    ),
                                                child: const Icon(
                                                  Icons.groups,
                                                  color: Colors.white,
                                                  size: 16,
                                                ),
                                              ),
                                        ),
                                      ),
                                      //  CircleAvatar(
                                      //   radius: 24,
                                      //   backgroundColor: Color.fromARGB(
                                      //     255,
                                      //     120,
                                      //     114,
                                      //     226,
                                      //   ),
                                      //   child: const Icon(
                                      //     Icons.group,
                                      //     color: Color.fromARGB(
                                      //       255,
                                      //       255,
                                      //       255,
                                      //       255,
                                      //     ),
                                      //     size: 28,
                                      //   ),
                                      // ),
                                      title: Text(
                                        team.teamName,
                                        style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 17,
                                        ),
                                      ),
                                      subtitle: Text(
                                        "Code: ${team.teamCode}",
                                        style: const TextStyle(
                                          fontSize: 12,
                                          color: Color.fromARGB(
                                            255,
                                            57,
                                            57,
                                            57,
                                          ),
                                        ),
                                      ),
                                      trailing: IntrinsicWidth(
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            if (team.statusName.toLowerCase() ==
                                                'active') ...[
                                              const Icon(
                                                Icons.check_circle,
                                                color: Colors.green,
                                                size: 20,
                                              ),
                                              const SizedBox(width: 4),
                                              const Text(
                                                'Active',
                                                style: TextStyle(
                                                  fontSize: 14,
                                                  color: Colors.green,
                                                  fontWeight: FontWeight.w600,
                                                ),
                                              ),
                                            ] else if (team.statusName
                                                    .toLowerCase() ==
                                                'inactive') ...[
                                              const Icon(
                                                Icons.remove_circle,
                                                color: Colors.red,
                                                size: 20,
                                              ),
                                              const SizedBox(width: 4),
                                              const Text(
                                                'Inactive',
                                                style: TextStyle(
                                                  fontSize: 14,
                                                  color: Colors.red,
                                                  fontWeight: FontWeight.w600,
                                                ),
                                              ),
                                            ] else ...[
                                              Text(
                                                team.statusName,
                                                overflow: TextOverflow.ellipsis,
                                                style: const TextStyle(
                                                  fontSize: 14,
                                                  color: Colors.black87,
                                                  fontWeight: FontWeight.w500,
                                                ),
                                              ),
                                            ],
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                );
                              },
                            );
                          } else if (state is CurrentTeamInfoNoInternet) {
                            return const NoInternetWidget();
                          } else if (state is CurrentTeamInfoError) {
                            return Center(child: Text(state.message));
                          }
                          return const Center(child: Text("Loading..."));
                        },
                      ),

                      const SizedBox(height: 32),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _showLogoutDialog() async {
    final shouldLogout = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: Row(
            children: const [
              Icon(Icons.exit_to_app_rounded, color: Colors.redAccent),
              SizedBox(width: 8),
              Text("Sign Out"),
            ],
          ),
          content: const Text(
            "Are you sure you want to sign out?",
            style: TextStyle(fontSize: 16),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text("Cancel"),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromARGB(255, 221, 72, 72),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              onPressed: () => Navigator.pop(context, true),
              child: const Text("Sign Out"),
            ),
          ],
        );
      },
    );

    if (shouldLogout == true) {
      context.read<AuthBloc>().add(LogoutEvent());
    }
  }
}
