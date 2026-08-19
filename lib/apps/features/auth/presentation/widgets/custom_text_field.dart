import 'package:flutter/material.dart';
import 'package:doctor_hunt/generated/colors.gen.dart';
import 'package:doctor_hunt/apps/core/utils/styles.dart';

/// Reusable rounded text field used across Sign up / Login / Forgot password
/// / Reset password screens.
///
/// - Pass [isPassword] to get an eye-toggle suffix icon.
/// - Pass [isValidated] to show a green check icon (e.g. a verified email).
class CustomTextField extends StatefulWidget {
  final String hintText;
  final TextEditingController? controller;
  final bool isPassword;
  final bool isValidated;
  final TextInputType keyboardType;

  const CustomTextField({
    super.key,
    required this.hintText,
    this.controller,
    this.isPassword = false,
    this.isValidated = false,
    this.keyboardType = TextInputType.text,
  });

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  bool _obscureText = true;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: widget.controller,
      obscureText: widget.isPassword ? _obscureText : false,
      keyboardType: widget.keyboardType,
      style: TextStyles.font14BlackMedium,
      decoration: InputDecoration(
        hintText: widget.hintText,
        hintStyle: TextStyles.font14GreyRegular,
        filled: true,
        fillColor: Colors.grey.shade100,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: ColorName.primaryColor, width: 1.5),
        ),
        suffixIcon: widget.isPassword
            ? IconButton(
                icon: Icon(
                  _obscureText
                      ? Icons.visibility_off_outlined
                      : Icons.visibility_outlined,
                  color: Colors.grey,
                  size: 20,
                ),
                onPressed: () => setState(() => _obscureText = !_obscureText),
              )
            : widget.isValidated
            ? Icon(Icons.check_circle, color: ColorName.primaryColor, size: 20)
            : null,
      ),
    );
  }
}
