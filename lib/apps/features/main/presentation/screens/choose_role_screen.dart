import 'package:flutter_svg/svg.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:doctor_hunt/generated/colors.gen.dart';
import 'package:doctor_hunt/apps/core/utils/styles.dart';

class ChooseRoleScreen extends StatefulWidget {
  const ChooseRoleScreen({super.key});

  @override
  State<ChooseRoleScreen> createState() => _ChooseRoleScreenState();
}

class _ChooseRoleScreenState extends State<ChooseRoleScreen> {
  String selectedRole = "patient";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              const SizedBox(height: 20),

              SvgPicture.asset("assets/svgs/logo.svg", width: 70),

              const SizedBox(height: 12),

              Text('Doctor Hunt', style: TextStyles.font24BlackBold),

              const SizedBox(height: 60),

              Text('Choose your role', style: TextStyles.font28BlackRegular),

              const SizedBox(height: 8),

              Text(
                'The selected role determines the experience and available features.',
                textAlign: TextAlign.center,
                style: TextStyles.font14BlackRegular,
              ),

              const SizedBox(height: 30),

              _buildRoleCard(
                title: "Patient",
                description:
                    "Find doctors, book appointments, and manage your medical records.",
                image: "assets/images/patient.png",
                role: "patient",
              ),

              const SizedBox(height: 16),

              _buildRoleCard(
                title: "Admin",
                description: "Manage doctors, appointments, and the platform.",
                image: "assets/images/admin.png",
                role: "admin",
              ),

              const Spacer(),

              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: () {},
                  child: const Text("Continue"),
                ),
              ),

              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  if (selectedRole == "patient") {
                    context.go('login');
                  } else if (selectedRole == "admin") {
                    context.go('login');
                  }
                },
                child: const Text("Continue"),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRoleCard({
    required String title,
    required String description,
    required String image,
    required String role,
  }) {
    final isSelected = selectedRole == role;

    return InkWell(
      onTap: () {
        setState(() {
          selectedRole = role;
        });
      },
      child: Container(
        height: 125,
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? ColorName.primaryColor : Colors.grey.shade300,
            width: 2,
          ),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.asset(image, width: 35, height: 35),

            const SizedBox(width: 16),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: TextStyles.font18BlackBold),

                  const SizedBox(height: 8),

                  Text(
                    description,
                    style: TextStyles.font14BlackRegular,
                    maxLines: 3,
                  ),
                ],
              ),
            ),

            if (isSelected)
              SvgPicture.asset("assets/svgs/check.svg", width: 24),
          ],
        ),
      ),
    );
  }
}
