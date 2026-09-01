import 'package:auto_route/auto_route.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:mero_din_app/core/common/widgets/image_source_selector_widget.dart';
import 'package:mero_din_app/core/constants/api_constants.dart';
import 'package:mero_din_app/core/common/widgets/no_internet_widget.dart';
import 'package:mero_din_app/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:mero_din_app/features/auth/presentation/bloc/auth_event.dart';
import 'package:mero_din_app/features/auth/presentation/bloc/auth_state.dart';
import 'package:mero_din_app/features/auth/presentation/pages/otp_screen.dart';
import 'package:mero_din_app/features/profile/domain/enitities/current_user_entity.dart';
import 'package:mero_din_app/features/profile/presentation/bloc/current_user_event.dart';
import 'package:mero_din_app/features/profile/presentation/pages/change_password.dart';
import 'package:mero_din_app/features/profile/presentation/pages/edit_user_form.dart';
import 'package:mero_din_app/features/upload/presentation/bloc/upload_image_bloc.dart';
import 'package:mero_din_app/features/upload/presentation/bloc/upload_image_state.dart';

import '../bloc/current_user_bloc.dart';
import '../bloc/current_user_state.dart';

@RoutePage()
class UserProfilePage extends StatefulWidget {
  const UserProfilePage({super.key});

  @override
  State<UserProfilePage> createState() => _UserProfilePageState();
}

class _UserProfilePageState extends State<UserProfilePage> {
  String getUserRole(int id) {
    switch (id) {
      case 1:
        return "Super Admin";
      case 2:
        return "Admin";
      case 3:
        return "Member";
      default:
        return "Unknown";
    }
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

  String email = "";
  @override
  void initState() {
    super.initState();
    context.read<CurrentUserBloc>().add(LoadCurrentUser());
  }

  final imageController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: const Text("User Profile"),
        centerTitle: true,
        elevation: 0,
        actions: [
          IconButton(
            icon: Icon(Icons.logout, color: Colors.white),
            onPressed: _showLogoutDialog,
            tooltip: 'Logout',
            style: IconButton.styleFrom(
              backgroundColor: Colors.white.withOpacity(0.1),
              shape: CircleBorder(),
            ),
          ),
        ],
      ),
      body: MultiBlocListener(
        listeners: [
          BlocListener<UploadBloc, UploadState>(
            listener: (context, state) {
              if (state is UploadImageSuccess) {
                final currentUserState = context.read<CurrentUserBloc>().state;
                if (currentUserState is CurrentUserLoaded) {
                  final updatedUser = CurrentUserEntity(
                    userId: currentUserState.userEntity.userId,
                    username: currentUserState.userEntity.username,
                    firstName: currentUserState.userEntity.firstName,
                    lastName: currentUserState.userEntity.lastName,
                    email: currentUserState.userEntity.email,
                    userGroupId: currentUserState.userEntity.userGroupId,
                    imgUrl: state.response.url ?? "",
                  );

                  context.read<CurrentUserBloc>().add(
                    EditCurrentUser(currentUserEntity: updatedUser),
                  );
                }
              }

              if (state is UploadFailure) {
                Fluttertoast.showToast(msg: state.error);
              }
            },
          ),
          BlocListener<CurrentUserBloc, CurrentUserState>(
            listener: (context, state) {
              if (state is CurrectUserUpdated) {
                Fluttertoast.showToast(msg: "Profile updated successfully");
                context.read<CurrentUserBloc>().add(LoadCurrentUser());
              }
              if (state is CurrentUserError) {
                Fluttertoast.showToast(msg: state.message);
              }
            },
          ),
          BlocListener<AuthBloc, AuthState>(
            listener: (context, state) {
              if (state is ChangePasswordSuccess) {
                Fluttertoast.showToast(msg: "Password changed successfully");
                context.read<CurrentUserBloc>().add(LoadCurrentUser());
              }
              if (state is ForgetPasswordSuccess) {
                Fluttertoast.showToast(
                  msg: "Password reset link sent to your email",
                );
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        OtpScreen(email: email, otp: state.message),
                  ),
                );
              }
              if (state is ChangePasswordFailure) {
                Fluttertoast.showToast(msg: state.message);
              }
            },
          ),
        ],
        child: BlocBuilder<CurrentUserBloc, CurrentUserState>(
          builder: (context, state) {
            if (state is CurrentUserLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is CurrentUserLoaded) {
              final userData = state.userEntity;
              return SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // -------- PROFILE IMAGE --------
                    Center(
                      child: Stack(
                        children: [
                          Container(
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black12,
                                  blurRadius: 10,
                                  offset: Offset(0, 4),
                                ),
                              ],
                            ),
                            child: ClipOval(
                              child: CachedNetworkImage(
                                imageUrl:
                                    "${ApiConstants.baseUrl}${userData.imgUrl}",
                                width: 120,
                                height: 120,
                                fit: BoxFit.cover,
                                placeholder: (context, url) => const SizedBox(
                                  width: 120,
                                  height: 120,
                                  child: Center(
                                    child: CircularProgressIndicator(),
                                  ),
                                ),
                                errorWidget: (context, url, error) =>
                                    const Icon(Icons.person, size: 70),
                              ),
                            ),
                          ),
                          Positioned(
                            right: 0,
                            bottom: 0,
                            child: GestureDetector(
                              onTap: () => showImageSourceSelector(context),
                              child: CircleAvatar(
                                radius: 18,
                                backgroundColor: Colors.blueAccent,
                                child: const Icon(
                                  Icons.edit,
                                  size: 18,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 18),

                    // -------- NAME --------
                    Text(
                      userData.fullName,
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 6),

                    // -------- EMAIL --------
                    Text(
                      userData.email,
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey.shade600,
                      ),
                    ),

                    const SizedBox(height: 28),

                    // -------- CARD DETAILS --------
                    Card(
                      elevation: 2,
                      shadowColor: const Color.fromARGB(66, 0, 0, 0),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(22),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 22,
                          vertical: 24,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Title section
                            Row(
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(6),
                                  decoration: BoxDecoration(
                                    color: Colors.blueAccent.withOpacity(0.1),
                                    shape: BoxShape.circle,
                                  ),
                                  child: const Icon(
                                    Icons.info_outline,
                                    color: Colors.blueAccent,
                                    size: 20,
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Text(
                                  "Profile Information",
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w700,
                                    color: Colors.grey.shade900,
                                  ),
                                ),
                              ],
                            ),

                            const SizedBox(height: 6),
                            Divider(
                              height: 26,
                              thickness: 1,
                              color: Colors.grey.shade300,
                            ),
                            const SizedBox(height: 14),

                            // Tiles
                            _modernTile(
                              "Username",
                              userData.username,
                              Icons.person_outline,
                            ),
                            _modernDivider(),

                            _modernTile(
                              "First Name",
                              userData.firstName,
                              Icons.badge_outlined,
                            ),
                            _modernDivider(),

                            _modernTile(
                              "Last Name",
                              userData.lastName,
                              Icons.person_2_outlined,
                            ),
                            _modernDivider(),

                            _modernTile(
                              "User Group",
                              getUserRole(userData.userGroupId),
                              Icons.group_outlined,
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 30),

                    // -------- EDIT USER BUTTON --------
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          backgroundColor: Colors.indigo, // UPDATED COLOR
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          elevation: 3,
                        ),
                        onPressed: () {
                          showModalBottomSheet(
                            context: context,
                            isScrollControlled: true,
                            shape: const RoundedRectangleBorder(
                              borderRadius: BorderRadius.vertical(
                                top: Radius.circular(24),
                              ),
                            ),
                            builder: (context) =>
                                BottomUserForm(data: userData),
                          );
                        },
                        child: const Text(
                          "Edit User",
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 18),

                    // -------- CHANGE PASSWORD BUTTON --------
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          backgroundColor: const Color.fromARGB(
                            255,
                            38,
                            210,
                            101,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          elevation: 3,
                        ),
                        onPressed: () {
                          showModalBottomSheet(
                            context: context,
                            isScrollControlled: true,
                            shape: const RoundedRectangleBorder(
                              borderRadius: BorderRadius.vertical(
                                top: Radius.circular(24),
                              ),
                            ),
                            builder: (context) =>
                                ChangePasswordForm(data: userData),
                          );
                        },
                        child: const Text(
                          "Change Password",
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 24),

                    // -------- FORGOT PASSWORD --------
                    GestureDetector(
                      onTap: () {
                        email = userData.email;
                        context.read<AuthBloc>().add(
                          ForgetPasswordSubmitted(email),
                        );
                      },
                      child: const Padding(
                        padding: EdgeInsets.symmetric(vertical: 6),
                        child: Text(
                          "Forgot Password?",
                          style: TextStyle(
                            color: Colors.redAccent, // UNIQUE COLOR
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            decoration: TextDecoration.underline,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            } else if (state is CurrentUserNoInternet) {
              return const NoInternetWidget();
            } else if (state is CurrentUserError) {
              return Center(child: Text(state.message));
            }
            return const Center(child: Text("Press button to load Users"));
          },
        ),
      ),
    );
  }

  Widget profileTile(String title, String value) {
    return ListTile(
      dense: true,
      title: Text(
        title,
        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
      ),
      subtitle: Text(value, style: const TextStyle(fontSize: 16)),
      leading: const Icon(Icons.person, color: Colors.blue),
    );
  }

  Widget _modernTile(String title, String value, IconData icon) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: Colors.blueAccent),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontSize: 13,
                  color: Colors.grey.shade600,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _modernDivider() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Divider(
        height: 1,
        thickness: 0.7,
        color: const Color.fromARGB(255, 255, 255, 255),
      ),
    );
  }
}
