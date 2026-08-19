import '../widgets/auth_header.dart';
import 'package:flutter/material.dart';
import '../widgets/otp_box_field.dart';
import '../widgets/primary_button.dart';
import '../widgets/auth_bottom_sheet.dart';

/// Step 2 of the password-reset flow: user enters the 4-digit code.
class OtpVerificationSheet extends StatefulWidget {
  final VoidCallback onContinue;

  const OtpVerificationSheet({super.key, required this.onContinue});

  @override
  State<OtpVerificationSheet> createState() => _OtpVerificationSheetState();
}

class _OtpVerificationSheetState extends State<OtpVerificationSheet> {
  String _code = '';

  @override
  Widget build(BuildContext context) {
    return AuthBottomSheet(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          const AuthHeader(
            title: 'Enter 4 Digits Code',
            subtitle:
                'Enter the 4 digits code that you received on your email.',
          ),
          const SizedBox(height: 20),
          OtpBoxField(onCompleted: (code) => setState(() => _code = code)),
          const SizedBox(height: 24),
          PrimaryButton(
            label: 'Continue',
            onPressed: _code.length == 4 ? widget.onContinue : () {},
          ),
        ],
      ),
    );
  }
}