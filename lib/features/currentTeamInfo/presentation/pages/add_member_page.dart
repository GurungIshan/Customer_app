import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:mero_din_app/core/theme/app_theme.dart';
import 'package:mero_din_app/features/currentTeamInfo/domain/entities/current_team_info_entity.dart';
import 'package:mero_din_app/features/currentTeamInfo/domain/entities/search_user_entity.dart';
import 'package:mero_din_app/features/currentTeamInfo/presentation/bloc/current_team/current_team_info_bloc.dart';
import 'package:mero_din_app/features/currentTeamInfo/presentation/bloc/current_team/current_team_info_event.dart';
import 'package:mero_din_app/features/currentTeamInfo/presentation/bloc/current_team/current_team_info_state.dart';
import 'package:mero_din_app/features/currentTeamInfo/presentation/bloc/search_user/search_user_bloc.dart';
import 'package:mero_din_app/features/currentTeamInfo/presentation/bloc/search_user/search_user_event.dart';
import 'package:mero_din_app/features/currentTeamInfo/presentation/bloc/search_user/search_user_state.dart';

class AddTeamMemberBottomSheet extends StatefulWidget {
  const AddTeamMemberBottomSheet({
    super.key,
    this.teamId,
    this.onSuccess,
    this.parentContext,
  });
  final int? teamId;
  final VoidCallback? onSuccess;
  final BuildContext? parentContext;
  @override
  State<AddTeamMemberBottomSheet> createState() =>
      _AddTeamMemberBottomSheetState();
}

class _AddTeamMemberBottomSheetState extends State<AddTeamMemberBottomSheet> {
  final TextEditingController _userIDController = TextEditingController();

  int? _selectedUserId;
  int? _selectedRole;
  int? _selectedTeamInfoID;

  @override
  void initState() {
    super.initState();
    context.read<CurrentTeamInfoBloc>().add(LoadCurrentTeamInfo());
  }

  void _submit() {
    final userID = _selectedUserId;
    final role = _selectedRole;
    final teamInfoID = widget.teamId ?? _selectedTeamInfoID;

    if (userID == null || teamInfoID == null || role == null) {
      // ScaffoldMessenger.of(widget.parentContext!).showSnackBar(
      //   const SnackBar(
      //     behavior: SnackBarBehavior.floating,
      //     margin: EdgeInsets.only(top: 10, left: 10, right: 10),
      //     backgroundColor: Colors.red,
      //     content: Text('Please select all fields'),
      //   ),
      // );
      Fluttertoast.showToast(
        msg: "Please select all fields",
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.TOP,
        timeInSecForIosWeb: 1,
        backgroundColor: Colors.red,
        textColor: Colors.white,
        fontSize: 16.0,
      );
      return;
    }

    final CurrentTeamInfoEntity data = CurrentTeamInfoEntity(
      teamInfoID: teamInfoID,
      userID: userID,
      role: role,
      teamName: '11',
      teamCode: '11',
      teamImage: '11',
      statusName: '11',
      updateKey: '11',
      recordStatus: 0,
      id: 0,
    );

    context.read<CurrentTeamInfoBloc>().add(AddCurrentTeamInfo(data));
    // Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final gradientColors = Theme.of(context).extension<AppGradientColors>()!;
    return Padding(
      padding: MediaQuery.of(context).viewInsets,
      child: SingleChildScrollView(
        child: Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          elevation: 6,
          shadowColor: Colors.black26,
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Add Team Member',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                      const SizedBox(height: 4),
                      // Container(
                      //   height: 4,
                      //   width: 180,
                      //   decoration: BoxDecoration(
                      //     gradient: LinearGradient(
                      //       colors: [
                      //         Color.fromARGB(255, 90, 143, 208),
                      //         Color.fromARGB(255, 79, 79, 123),
                      //       ],
                      //     ),
                      //     borderRadius: BorderRadius.circular(2),
                      //   ),
                      // ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                /// 🔍 Search User by Email
                BlocBuilder<UserSearchBloc, UserSearchState>(
                  builder: (context, state) {
                    return Autocomplete<SearchUserEntity>(
                      displayStringForOption: (option) => option.email,
                      optionsBuilder: (textEditingValue) {
                        if (textEditingValue.text.isEmpty) {
                          return const Iterable.empty();
                        }
                        context.read<UserSearchBloc>().add(
                              FetchUserSuggestions(textEditingValue.text),
                            );
                        if (state is UserSearchSuccess) return state.users;
                        return const Iterable.empty();
                      },
                      onSelected: (selectedUser) {
                        _selectedUserId = selectedUser.id;
                        _userIDController.text = selectedUser.email;
                      },
                      fieldViewBuilder:
                          (context, controller, focusNode, onEditingComplete) {
                        return TextField(
                          controller: controller,
                          focusNode: focusNode,
                          decoration: InputDecoration(
                            labelText: 'Search User by Email',
                            prefixIcon: const Icon(
                              Icons.search,
                              color: Colors.black,
                              // fontWeight: FontWeight.bold,
                            ),
                            filled: true,
                            fillColor: Colors.grey.shade100,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide.none,
                            ),
                          ),
                        );
                      },
                    );
                  },
                ),

                const SizedBox(height: 20),

                /// 🏷 Team Dropdown
                if (widget.teamId == null)
                  BlocBuilder<CurrentTeamInfoBloc, CurrentTeamInfoState>(
                    builder: (context, state) {
                      if (state is CurrentTeamInfoLoading) {
                        return const Center(child: CircularProgressIndicator());
                      } else if (state is CurrentTeamInfoLoaded) {
                        final teams = state.teamInfo;
                        return DropdownButtonFormField<int>(
                          value: _selectedTeamInfoID,
                          hint: const Text('Select Team'),
                          decoration: InputDecoration(
                            filled: true,
                            fillColor: Colors.grey.shade100,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          items: teams
                              .map(
                                (team) => DropdownMenuItem(
                                  value: team.teamInfoID,
                                  child: Text(team.teamName),
                                ),
                              )
                              .toList(),
                          onChanged: (val) =>
                              setState(() => _selectedTeamInfoID = val),
                        );
                      } else if (state is CurrentTeamInfoError) {
                        return Text(
                          'Error loading teams: ${state.message}',
                          style: const TextStyle(color: Colors.red),
                        );
                      } else {
                        return const Text('No teams found');
                      }
                    },
                  ),
                if (widget.teamId == null) const SizedBox(height: 20),

                ///  Role Dropdown
                DropdownButtonFormField<int>(
                  value: _selectedRole,
                  hint: const Text('Select Role'),
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Colors.grey.shade100,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                    prefixIcon: const Icon(
                      Icons.person,
                      color: Color.fromARGB(255, 0, 0, 0),
                      // fontWeight: FontWeight.bold,
                    ), // Added icon
                  ),
                  items: const [
                    DropdownMenuItem(value: 1, child: Text('Super Admin')),
                    DropdownMenuItem(value: 2, child: Text('Admin')),
                    DropdownMenuItem(value: 3, child: Text('Member')),
                  ],
                  onChanged: (val) => setState(() => _selectedRole = val),
                ),

                const SizedBox(height: 30),

                ///  Submit Button
                BlocConsumer<CurrentTeamInfoBloc, CurrentTeamInfoState>(
                  listener: (context, state) {
                    if (state is CurrentTeamInfoSuccess) {
                      // ScaffoldMessenger.of(widget.parentContext!).showSnackBar(
                      //   const SnackBar(
                      //     backgroundColor: Colors.green,
                      //     content: Text('User added successfully'),
                      //   ),
                      // );
                      Fluttertoast.showToast(
                        msg: "User added successfully",
                        toastLength: Toast.LENGTH_SHORT,
                        gravity: ToastGravity.TOP,
                        timeInSecForIosWeb: 1,
                        backgroundColor: Colors.green,
                        textColor: Colors.white,
                        fontSize: 16.0,
                      );
                      _userIDController.clear();
                      setState(() {
                        _selectedUserId = null;
                        _selectedRole = null;
                        _selectedTeamInfoID = null;
                      });
                      if (widget.onSuccess != null) widget.onSuccess!();
                      Navigator.pop(context);
                    } else if (state is CurrentTeamInfoError) {
                      // ScaffoldMessenger.of(widget.parentContext!).showSnackBar(
                      //   SnackBar(
                      //     backgroundColor: Colors.red,
                      //     content: Text(state.message),
                      //   ),
                      // );
                      Fluttertoast.showToast(
                        msg: state.message,
                        toastLength: Toast.LENGTH_SHORT,
                        gravity: ToastGravity.TOP,
                        timeInSecForIosWeb: 1,
                        backgroundColor: Colors.red,
                        textColor: Colors.white,
                        fontSize: 16.0,
                      );
                    }
                  },
                  builder: (context, state) {
                    return SizedBox(
                      width: double.infinity,
                      child: Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              gradientColors.secondaryTop,
                              gradientColors.secondaryBottom,
                            ],
                          ),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: ElevatedButton.icon(
                          onPressed:
                              state is CurrentTeamInfoLoading ? null : _submit,
                          icon: const Icon(
                            Icons.check_circle_outline,
                            color: Colors.white,
                          ),
                          label: state is CurrentTeamInfoLoading
                              ? const SizedBox(
                                  width: 18,
                                  height: 18,
                                  child: CircularProgressIndicator(
                                    color: Colors.white,
                                    strokeWidth: 2,
                                  ),
                                )
                              : const Text(
                                  'Add Member',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.transparent,
                            elevation: 0,
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
