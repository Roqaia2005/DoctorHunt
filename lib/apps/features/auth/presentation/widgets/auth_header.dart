import 'package:flutter/material.dart';
import 'package:doctor_hunt/apps/core/utils/styles.dart';



/// Title + subtitle block reused across every auth screen
/// ("Join us to start searching", "Welcome back", "Forgot password"...).
class AuthHeader extends StatelessWidget {
  final String title;
  final String subtitle;

  const AuthHeader({
    super.key,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: TextStyles.font22BlackBold),
        const SizedBox(height: 8),
        Text(subtitle, style: TextStyles.font13GreyRegular),
      ],
    );
  }
}