import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:mero_din_app/features/profile/domain/enitities/current_user_entity.dart';
import 'package:mero_din_app/features/profile/presentation/bloc/current_user_bloc.dart';
import 'package:mero_din_app/features/profile/presentation/bloc/current_user_event.dart';

class BottomUserForm extends StatefulWidget {
  final CurrentUserEntity? data;

  const BottomUserForm({super.key, this.data});

  @override
  State<BottomUserForm> createState() => _BottomUserFormState();
}

class _BottomUserFormState extends State<BottomUserForm> {
  late final TextEditingController firstNameController;
  late final TextEditingController lastNameController;

  int? selectedUserGroupId = 2;

  @override
  void initState() {
    super.initState();

    firstNameController = TextEditingController();
    lastNameController = TextEditingController();

    if (widget.data != null) {
      final data = widget.data!;
      firstNameController.text = data.firstName;
      lastNameController.text = data.lastName;
      selectedUserGroupId = data.userGroupId;
    }
  }

  @override
  void dispose() {
    firstNameController.dispose();
    lastNameController.dispose();
    super.dispose();
  }

  void _save() {
    final newUserInfo = CurrentUserEntity(
      userId: widget.data!.userId,
      username: widget.data!.username,
      firstName: firstNameController.text,
      lastName: lastNameController.text,
      email: widget.data!.email,
      userGroupId: selectedUserGroupId ?? 0,
      imgUrl: widget.data!.imgUrl,
    );

    context.read<CurrentUserBloc>().add(
      EditCurrentUser(currentUserEntity: newUserInfo),
    );

    Navigator.pop(context);
  }

  void _cancel() {
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: EdgeInsets.only(
        left: 20,
        right: 20,
        top: 16,
        bottom: MediaQuery.of(context).viewInsets.bottom + 16,
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              "Update User",
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
                fontSize: 20,
              ),
            ),

            const SizedBox(height: 20),

            /// FIRST NAME
            CustomTextFormField(
              name: 'First Name',
              controller: firstNameController,
            ),

            const SizedBox(height: 20),

            /// LAST NAME
            CustomTextFormField(
              name: 'Last Name',
              controller: lastNameController,
            ),

            const SizedBox(height: 20),

            /// USER ROLE DROPDOWN
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'User Role',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  decoration: BoxDecoration(
                    color: Color(0xFFE0E0E0),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: DropdownButton<int>(
                    value: selectedUserGroupId,
                    isExpanded: true,
                    underline: const SizedBox(),
                    items: const [
                      DropdownMenuItem(value: 1, child: Text("Super Admin")),
                      DropdownMenuItem(value: 2, child: Text("Admin")),
                      DropdownMenuItem(value: 3, child: Text("Waiter")),
                    ],
                    onChanged: (value) {
                      setState(() => selectedUserGroupId = value);
                    },
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            /// BUTTONS
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    icon: const Icon(Icons.save_rounded),
                    label: const Text('सेभ गर्नुहोस्'),
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      backgroundColor: const Color.fromARGB(255, 47, 160, 68),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: _save,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton.icon(
                    icon: const Icon(Icons.cancel, size: 20),
                    label: const Text('Cancel'),
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      backgroundColor: const Color.fromARGB(255, 236, 44, 44),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: _cancel,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}

class CustomTextFormField extends StatelessWidget {
  final String name;
  final TextEditingController controller;

  const CustomTextFormField({
    super.key,
    required this.name,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          name,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            color: Colors.grey[200],
            borderRadius: BorderRadius.circular(20),
          ),
          child: TextField(
            controller: controller,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
            decoration: const InputDecoration(
              border: InputBorder.none,
              contentPadding: EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 16,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
