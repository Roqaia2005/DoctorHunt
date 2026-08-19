import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:doctor_hunt/apps/core/utils/styles.dart';

/// One outlined social button. Used inside [SocialLoginRow] for
/// Google / Facebook, but generic enough to reuse for other providers.
class SocialButton extends StatelessWidget {
  final String assetIcon;
  final String label;
  final VoidCallback onTap;

  const SocialButton({
    super.key,
    required this.assetIcon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: OutlinedButton.icon(
        onPressed: onTap,
        icon: SvgPicture.asset(assetIcon, width: 18, height: 18),
        label: Text(label, style: TextStyles.font14BlackMedium),
        style: OutlinedButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 14),
          side: BorderSide(color: Colors.grey.shade300),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      ),
    );
  }
}
