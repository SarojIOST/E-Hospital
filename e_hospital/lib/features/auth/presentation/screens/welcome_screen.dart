// ignore_for_file: prefer_const_constructors, require_trailing_commas
import 'package:e_hospital/app/router/route_names.dart';
import 'package:e_hospital/app/theme/app_colors.dart';
import 'package:e_hospital/app/theme/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        backgroundColor: AppColors.background,
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Spacer(),
                Container(
                  height: 220,
                  decoration: BoxDecoration(
                    color: AppColors.primaryLight,
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: const Center(
                    child: Icon(
                      Icons.health_and_safety,
                      size: 100,
                      color: AppColors.primary,
                    ),
                  ),
                ),
                const SizedBox(height: 32),
                Text(
                  'All-in-One Healthcare App',
                  style: AppTextStyles.displayMedium,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 12),
                Text(
                  'Connect with verified doctors, order medicines, '
                  'book diagnostic lab tests & emergency ambulances.',
                  style: AppTextStyles.bodyMedium,
                  textAlign: TextAlign.center,
                ),
                const Spacer(),
                ElevatedButton(
                  onPressed: () => context.push(RouteNames.userTypeSelection),
                  child: const Text('Get Started'),
                ),
                const SizedBox(height: 16),
              ],
            ),
          ),
        ),
      );
}
