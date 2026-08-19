import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:doctor_hunt/apps/features/auth/presentation/screens/login_screen.dart';
import 'package:doctor_hunt/apps/features/auth/presentation/screens/signup_screen.dart';
import 'package:doctor_hunt/apps/features/main/presentation/screens/onboarding_screen.dart';
import 'package:doctor_hunt/apps/features/main/presentation/screens/choose_role_screen.dart';

final GoRouter router = GoRouter(
  routes: <RouteBase>[
    GoRoute(
      path: '/',
      builder: (BuildContext context, GoRouterState state) {
        return const OnboardingScreen();
      },
      routes: <RouteBase>[
        GoRoute(
          path: 'choose_role',
          builder: (BuildContext context, GoRouterState state) {
            return const ChooseRoleScreen();
          },
        ),
        GoRoute(
          path: 'login',
          builder: (context, state) {
            return const LoginScreen();
          },
        ),
        GoRoute(
          path: 'signup',
          builder: (context, state) {
            return const SignUpScreen();
          },
        ),
      ],
    ),
  ],
);
