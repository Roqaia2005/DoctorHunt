import 'package:flutter/material.dart';
import 'package:doctor_hunt/apps/features/auth/presentation/widgets/social_button.dart';



class SocialLoginRow extends StatelessWidget {
  final VoidCallback onGoogleTap;
  final VoidCallback onFacebookTap;

  const SocialLoginRow({
    super.key,
    required this.onGoogleTap,
    required this.onFacebookTap,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SocialButton(
          assetIcon: 'assets/svgs/google.svg',
          label: 'Google',
          onTap: onGoogleTap,
        ),
        const SizedBox(width: 12),
        SocialButton(
          assetIcon: 'assets/svgs/facebook.svg',
          label: 'Facebook',
          onTap: onFacebookTap,
        ),
      ],
    );
  }
}