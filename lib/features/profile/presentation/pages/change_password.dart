import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:mero_din_app/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:mero_din_app/features/auth/presentation/bloc/auth_event.dart';

import 'package:mero_din_app/features/profile/domain/enitities/current_user_entity.dart';

import 'package:mero_din_app/features/profile/presentation/widgets/password_field_widget.dart';

import '../../../auth/domain/models/change_password_payload.dart';

class ChangePasswordForm extends StatefulWidget {
  final CurrentUserEntity? data;

  const ChangePasswordForm({super.key, this.data});

  @override
  State<ChangePasswordForm> createState() => _ChangePasswordFormState();
}

class _ChangePasswordFormState extends State<ChangePasswordForm> {
  final TextEditingController currentPasswordController =
      TextEditingController();
  final TextEditingController newPasswordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();

  bool showCurrent = false;
  bool showNew = false;
  bool showConfirm = false;

  @override
  void dispose() {
    currentPasswordController.dispose();
    newPasswordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  void _save() {
    final current = currentPasswordController.text.trim();
    final newPass = newPasswordController.text.trim();
    final confirm = confirmPasswordController.text.trim();

    if (current.isEmpty || newPass.isEmpty || confirm.isEmpty) {
      _showMessage("Please fill all fields.");
      return;
    }

    if (newPass.length < 6) {
      _showMessage("New password must be at least 6 characters.");
      return;
    }

    if (newPass != confirm) {
      _showMessage("New password and confirm password do not match.");
      return;
    }

    if (newPass == current) {
      _showMessage("New password cannot be the same as current password.");
      return;
    }
    final payload = ChangePasswordPayload(
      oldPassword: current,
      newPassword: newPass,
    );
    // // Add your BLoC call here
    context.read<AuthBloc>().add(
          ChangePasswordSubmitted(payload),
        );

    Navigator.pop(context);
  }

  void _showMessage(String message) {
    // ScaffoldMessenger.of(context).showSnackBar(
    //   SnackBar(content: Text(message)),
    // );
    Fluttertoast.showToast(
        backgroundColor: Colors.red, gravity: ToastGravity.TOP, msg: message);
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
              "Change Password",
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
                fontSize: 20,
              ),
            ),

            const SizedBox(height: 20),

            /// CURRENT PASSWORD
            PasswordField(
              label: "Current Password",
              controller: currentPasswordController,
              visible: showCurrent,
              onToggle: () => setState(() => showCurrent = !showCurrent),
            ),

            const SizedBox(height: 20),

            /// NEW PASSWORD
            PasswordField(
              label: "New Password",
              controller: newPasswordController,
              visible: showNew,
              onToggle: () => setState(() => showNew = !showNew),
            ),

            const SizedBox(height: 20),

            /// CONFIRM PASSWORD
            PasswordField(
              label: "Confirm Password",
              controller: confirmPasswordController,
              visible: showConfirm,
              onToggle: () => setState(() => showConfirm = !showConfirm),
            ),

            const SizedBox(height: 20),

            /// BUTTONS
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    icon: const Icon(Icons.save_rounded),
                    label: const Text('अपडेट गर्नुहोस्'),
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
