import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:doctor_hunt/apps/features/main/data/models/onboarding_data.dart';
import 'package:doctor_hunt/apps/features/main/presentation/widgets/onboarding_page.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _controller = PageController();
  int _currentPage = 0;

  final List<OnboardingData> _pages = const [
    OnboardingData(
      image: 'assets/images/onboarding1.png',
      title: 'Find Trusted Doctors',
      subtitle:
          'Contrary to popular belief. Lorem Ipsum is not simply random '
          'text. It has roots in a piece of it over 2000 years old.',
    ),
    OnboardingData(
      image: 'assets/images/onboarding2.png',
      title: 'Choose Best Doctors',
      subtitle:
          'Contrary to popular belief. Lorem Ipsum is not simply random '
          'text. It has roots in a piece of it over 2000 years old.',
    ),
    OnboardingData(
      image: 'assets/images/onboarding3.png',
      title: 'Easy Appointments',
      subtitle:
          'Contrary to popular belief. Lorem Ipsum is not simply random '
          'text. It has roots in a piece of it over 2000 years old.',
    ),
  ];

  void _goToNextPage() {
    if (_currentPage < _pages.length - 1) {
      _controller.nextPage(
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeInOut,
      );
    } else {
      _finishOnboarding();
    }
  }

  void _finishOnboarding() {
    context.go('/choose_role');
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: PageView.builder(
        controller: _controller,
        itemCount: _pages.length,
        onPageChanged: (index) => setState(() => _currentPage = index),
        itemBuilder: (context, index) {
          return OnboardingPage(
            data: _pages[index],
            isLastPage: index == _pages.length - 1,
            onNext: _goToNextPage,
            onSkip: _finishOnboarding,
          );
        },
      ),
    );
  }
}
