import 'package:auto_route/auto_route.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:mero_din_app/core/constants/api_constants.dart';
import 'package:mero_din_app/core/router/app_router.dart';
import 'package:mero_din_app/features/currentTeamInfo/domain/entities/current_team_info_entity.dart';
import 'package:mero_din_app/features/taskmanager/presentation/pages/taskmanager_page.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key, required this.currentTeamInfo});
  final CurrentTeamInfoEntity currentTeamInfo;
  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFF8FFF9), Color(0xFFE8F5E9)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            // Responsive header height
            DrawerHeader(
              margin: EdgeInsets.zero,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Color.fromARGB(255, 90, 143, 208),
                    Color.fromARGB(255, 79, 79, 123),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black26,
                    offset: Offset(0, 2),
                    blurRadius: 8,
                  ),
                ],
              ),

              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Row for logo + titles (keeps things compact)
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        ClipOval(
                          child: CachedNetworkImage(
                            imageUrl:
                                "${ApiConstants.baseUrl}${currentTeamInfo.teamImage}",
                            width: 80,
                            height: 80,
                            fit: BoxFit.cover,
                            placeholder: (context, url) => SizedBox(
                              width: 80,
                              height: 80,
                              child: const Center(
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              ),
                            ),
                            errorWidget: (context, url, error) => CircleAvatar(
                              radius: 80,
                              backgroundColor: Colors.blue,
                              child: const Icon(
                                Icons.person,
                                color: Colors.white,
                                size: 16,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        // Make texts flexible to avoid overflow
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                'मेरो दिन',
                                style: TextStyle(
                                  fontWeight: FontWeight.w900,
                                  fontSize: 30,
                                  // letterSpacing: 1,
                                  // Add gradient color effect
                                  foreground: Paint()
                                    ..shader =
                                        const LinearGradient(
                                          colors: [
                                            Color.fromARGB(
                                              255,
                                              203,
                                              239,
                                              208,
                                            ), // soft blue
                                            Color.fromARGB(
                                              255,
                                              255,
                                              255,
                                              255,
                                            ), // teal blend
                                          ],
                                          begin: Alignment.topLeft,
                                          end: Alignment.bottomRight,
                                        ).createShader(
                                          Rect.fromLTWH(0, 0, 200, 70),
                                        ),
                                  shadows: const [
                                    Shadow(
                                      offset: Offset(2, 3),
                                      blurRadius: 6,
                                      color: Colors.black45,
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 6),
                              // team name might be long — truncate with ellipsis
                              Container(
                                margin: const EdgeInsets.only(left: 4),
                                padding: const EdgeInsets.symmetric(
                                  vertical: 4,
                                  horizontal: 12,
                                ),
                                decoration: BoxDecoration(
                                  gradient: const LinearGradient(
                                    colors: [
                                      Color.fromARGB(255, 62, 211, 102),
                                      Color.fromARGB(255, 8, 155, 52),
                                    ],
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                  ),
                                  borderRadius: BorderRadius.circular(10),
                                  // boxShadow: [
                                  //   BoxShadow(
                                  //     color: Colors.black26,
                                  //     blurRadius: 6,
                                  //     offset: Offset(2, 3),
                                  //   ),
                                  // ],
                                ),
                                child: Text(
                                  currentTeamInfo.teamName ?? '',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                    letterSpacing: 0.8,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 10),

                    // Optional smaller info row (e.g., email or subtitle) safely wrapped
                    // Text(
                    //   'Some short subtitle',
                    //   style: TextStyle(color: Colors.white70, fontSize: 12),
                    //   maxLines: 1,
                    //   overflow: TextOverflow.ellipsis,
                    // ),
                  ],
                ),
              ),
            ),

            ListTile(
              leading: const Icon(Icons.home, color: Colors.green),
              title: const Text(
                'Home',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
              ),
              onTap: () {
                Navigator.pop(context);

                context.router.replaceAll([
                  CalenderNavigationRoute(currentTeamInfo: currentTeamInfo),
                ]);
              },
            ),

            ListTile(
              leading: const Icon(Icons.group_outlined, color: Colors.green),
              title: const Text(
                'Team Members',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
              ),
              onTap: () {
                Navigator.pop(context);

                context.router.replaceAll([
                  MembersInfoRoute(teamMember: currentTeamInfo),
                ]);
              },
            ),

            // const Divider(thickness: 1, indent: 16, endIndent: 16),
            ListTile(
              leading: const Icon(Icons.note, color: Colors.green),
              title: const Text(
                'Notes',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
              ),
              onTap: () {
                Navigator.pop(context);

                context.router.replaceAll([
                  NotesRoute(currentTeamInfo: currentTeamInfo),
                ]);
              },
            ),
            ListTile(
              leading: const Icon(Icons.chat_outlined, color: Colors.green),
              title: const Text(
                'Chat',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
              ),
              onTap: () {
                // Navigator.pop(context);
                // Navigator.push(
                //   context,
                //   MaterialPageRoute(builder: (context) => ChatPage()),
                // );
                // context.router.replaceAll([
                //   NotesRoute(currentTeamInfo: currentTeamInfo),
                // ]);
              },
            ),

            ListTile(
              leading: const Icon(Icons.task, color: Colors.green),
              title: const Text(
                'Task Manager',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
              ),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        TaskmanagerPage(currentTeamInfo: currentTeamInfo),
                  ),
                );
              },
            ),

            // const Divider(thickness: 1, indent: 16, endIndent: 16),
            ListTile(
              leading: const Icon(Icons.exit_to_app_rounded, color: Colors.red),
              title: const Text(
                'Exit',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: Colors.red,
                ),
              ),
              onTap: () {
                // Navigator.pop(context);

                context.router.replaceAll([const DashboardRoute()]);
              },
            ),
          ],
        ),
      ),
    );
  }

  // void _showExitDialog(BuildContext context) {
  //   showDialog(
  //     context: context,
  //     builder: (ctx) => AlertDialog(
  //       title: const Text("Confirm Exit"),
  //       content: const Text("Are you sure you want to exit the app?"),
  //       actions: [
  //         TextButton(
  //           onPressed: () => Navigator.pop(ctx),
  //           child: const Text("Cancel"),
  //         ),
  //         TextButton(
  //           onPressed: () {
  //             // Navigator.pop(ctx);
  //             // Navigator.of(context).pop(); // Close the app (optional)
  //           },
  //           child: const Text("Exit", style: TextStyle(color: Colors.red)),
  //         ),
  //       ],
  //     ),
  //   );
  // }
}
