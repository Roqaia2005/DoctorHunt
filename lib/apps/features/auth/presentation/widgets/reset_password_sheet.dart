import '../widgets/auth_header.dart';
import 'package:flutter/material.dart';
import '../widgets/primary_button.dart';
import '../widgets/auth_bottom_sheet.dart';
import '../widgets/custom_text_field.dart';

/// Step 3 of the password-reset flow: user sets a new password.
class ResetPasswordSheet extends StatefulWidget {
  final VoidCallback onUpdate;

  const ResetPasswordSheet({super.key, required this.onUpdate});

  @override
  State<ResetPasswordSheet> createState() => _ResetPasswordSheetState();
}

class _ResetPasswordSheetState extends State<ResetPasswordSheet> {
  final _newPasswordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  @override
  void dispose() {
    _newPasswordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AuthBottomSheet(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          const AuthHeader(
            title: 'Reset Password',
            subtitle:
                'Set the new password for your account so you can login and access all the features.',
          ),
          const SizedBox(height: 20),
          CustomTextField(
            hintText: 'New Password',
            controller: _newPasswordController,
            isPassword: true,
          ),
          const SizedBox(height: 14),
          CustomTextField(
            hintText: 'Re-enter Password',
            controller: _confirmPasswordController,
            isPassword: true,
          ),
          const SizedBox(height: 24),
          PrimaryButton(label: 'Update Password', onPressed: widget.onUpdate),
        ],
      ),
    );
  }
}