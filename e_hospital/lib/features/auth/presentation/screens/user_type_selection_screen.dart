// ignore_for_file: prefer_const_constructors, require_trailing_commas
import 'package:e_hospital/app/router/route_names.dart';
import 'package:e_hospital/app/theme/app_colors.dart';
import 'package:e_hospital/app/theme/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class UserTypeSelectionScreen extends StatelessWidget {
  const UserTypeSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Select Your Role')),
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'Welcome to E-Hospital',
                  style: AppTextStyles.headlineLarge,
                ),
                const SizedBox(height: 8),
                Text(
                  'Please select how you want to continue',
                  style: AppTextStyles.bodyMedium,
                ),
                const SizedBox(height: 32),
                _RoleCard(
                  title: 'Patient',
                  subtitle: 'Book appointments, order medicines & lab tests',
                  icon: Icons.person,
                  color: AppColors.primary,
                  onTap: () => context.push(RouteNames.patientLogin),
                ),
                const SizedBox(height: 16),
                _RoleCard(
                  title: 'Doctor',
                  subtitle: 'Manage appointments, write prescriptions & chats',
                  icon: Icons.medical_services,
                  color: AppColors.secondary,
                  onTap: () => context.push(RouteNames.doctorLogin),
                ),
                const SizedBox(height: 16),
                _RoleCard(
                  title: 'Delivery Partner',
                  subtitle: 'Deliver pharmacy orders & track earnings',
                  icon: Icons.local_shipping,
                  color: AppColors.warning,
                  onTap: () => context.push(RouteNames.deliveryLogin),
                ),
              ],
            ),
          ),
        ),
      );
}

class _RoleCard extends StatelessWidget {
  const _RoleCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Card(
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(icon, size: 32, color: color),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title, style: AppTextStyles.titleLarge),
                      const SizedBox(height: 4),
                      Text(
                        subtitle,
                        style: AppTextStyles.bodySmall,
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.chevron_right),
              ],
            ),
          ),
        ),
      );
}
