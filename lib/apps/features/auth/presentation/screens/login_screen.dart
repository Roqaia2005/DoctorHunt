import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import '../widgets/primary_button.dart';
import 'package:go_router/go_router.dart';
import '../widgets/social_login_row.dart';
import '../widgets/custom_text_field.dart';
import 'package:doctor_hunt/apps/core/utils/styles.dart' show TextStyles;
import 'package:doctor_hunt/apps/features/auth/presentation/widgets/auth_header.dart';
import 'package:doctor_hunt/apps/features/auth/presentation/screens/signup_screen.dart';
import 'package:doctor_hunt/apps/features/auth/presentation/widgets/reset_password_sheet.dart';
import 'package:doctor_hunt/apps/features/auth/presentation/widgets/forget_password_sheet.dart';
import 'package:doctor_hunt/apps/features/auth/presentation/widgets/otp_verification_sheet.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _onLogin() {
    // TODO: hook up login logic
  }

  void _goToSignUp() {
    context.go('signup');
  }

  // ---- Forgot password -> OTP -> Reset password chain ----

  void _openForgotPassword() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => ForgotPasswordSheet(
        onContinue: () {
          Navigator.of(context).pop();
          _openOtpVerification();
        },
      ),
    );
  }

  void _openOtpVerification() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => OtpVerificationSheet(
        onContinue: () {
          Navigator.of(context).pop();
          _openResetPassword();
        },
      ),
    );
  }

  void _openResetPassword() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => ResetPasswordSheet(
        onUpdate: () {
          Navigator.of(context).pop();
          // TODO: show success state / navigate back to login
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFEAF6FB), Color(0xFFE3F7EF)],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const AuthHeader(
                  title: 'Welcome back',
                  subtitle:
                      'You can search course, apply course and find scholarship for abroad studies',
                ),
                const SizedBox(height: 24),
                SocialLoginRow(onGoogleTap: () {}, onFacebookTap: () {}),
                const SizedBox(height: 20),
                CustomTextField(
                  hintText: 'Email',
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  isValidated: true,
                ),
                const SizedBox(height: 14),
                CustomTextField(
                  hintText: 'Password',
                  controller: _passwordController,
                  isPassword: true,
                ),
                const SizedBox(height: 20),
                PrimaryButton(label: 'Login', onPressed: _onLogin),
                const SizedBox(height: 16),
                Center(
                  child: GestureDetector(
                    onTap: _openForgotPassword,
                    child: Text(
                      'Forgot password',
                      style: TextStyles.font13PrimaryMedium,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Center(
                  child: RichText(
                    text: TextSpan(
                      style: TextStyles.font13GreyRegular,
                      children: [
                        const TextSpan(text: "Don't have an account? "),
                        TextSpan(
                          text: 'Join us',
                          style: TextStyles.font13PrimaryMedium,
                          recognizer: TapGestureRecognizer()
                            ..onTap = _goToSignUp,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
