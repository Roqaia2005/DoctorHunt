import '../widgets/auth_header.dart';
import 'package:flutter/material.dart';
import '../widgets/primary_button.dart';
import '../widgets/auth_bottom_sheet.dart';
import '../widgets/custom_text_field.dart';

/// Step 1 of the password-reset flow: user enters their email.
class ForgotPasswordSheet extends StatefulWidget {
  final VoidCallback onContinue;

  const ForgotPasswordSheet({super.key, required this.onContinue});

  @override
  State<ForgotPasswordSheet> createState() => _ForgotPasswordSheetState();
}

class _ForgotPasswordSheetState extends State<ForgotPasswordSheet> {
  final _emailController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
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
            title: 'Forgot password',
            subtitle:
                'Enter your email for the verification process, we will send 4 digits code to your email.',
          ),
          const SizedBox(height: 20),
          CustomTextField(
            hintText: 'Email',
            controller: _emailController,
            keyboardType: TextInputType.emailAddress,
          ),
          const SizedBox(height: 24),
          PrimaryButton(label: 'Continue', onPressed: widget.onContinue),
        ],
      ),
    );
  }
}