import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:doctor_hunt/generated/colors.gen.dart';
import 'package:doctor_hunt/apps/core/utils/styles.dart';
import 'package:doctor_hunt/apps/features/auth/presentation/widgets/auth_header.dart';
import 'package:doctor_hunt/apps/features/auth/presentation/screens/login_screen.dart';
import 'package:doctor_hunt/apps/features/auth/presentation/widgets/primary_button.dart';
import 'package:doctor_hunt/apps/features/auth/presentation/widgets/social_login_row.dart';
import 'package:doctor_hunt/apps/features/auth/presentation/widgets/custom_text_field.dart';



class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _agreedToTerms = false;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _onSignUp() {
    // TODO: hook up sign up logic
  }

  void _goToLogin() {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => const LoginScreen()),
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
                  title: 'Join us to start searching',
                  subtitle:
                      'You can search course, apply course and find scholarship for abroad studies',
                ),
                const SizedBox(height: 24),
                SocialLoginRow(onGoogleTap: () {}, onFacebookTap: () {}),
                const SizedBox(height: 20),
                CustomTextField(hintText: 'Name', controller: _nameController),
                const SizedBox(height: 14),
                CustomTextField(
                  hintText: 'Email',
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                ),
                const SizedBox(height: 14),
                CustomTextField(
                  hintText: 'Password',
                  controller: _passwordController,
                  isPassword: true,
                ),
                const SizedBox(height: 14),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(
                      width: 22,
                      height: 22,
                      child: Checkbox(
                        value: _agreedToTerms,
                        activeColor: ColorName.primaryColor,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(4),
                        ),
                        onChanged: (value) =>
                            setState(() => _agreedToTerms = value ?? false),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'I agree with the Terms of Service and Privacy Policy',
                        style: TextStyles.font12GreyRegular,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                PrimaryButton(label: 'Sign up', onPressed: _onSignUp),
                const SizedBox(height: 16),
                Center(
                  child: RichText(
                    text: TextSpan(
                      style: TextStyles.font13GreyRegular,
                      children: [
                        const TextSpan(text: 'Have an account? '),
                        TextSpan(
                          text: 'Log in',
                          style: TextStyles.font13PrimaryMedium,
                          recognizer: TapGestureRecognizer()
                            ..onTap = _goToLogin,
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