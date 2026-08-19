// ignore_for_file: prefer_const_constructors, require_trailing_commas, lines_longer_than_80_chars, unnecessary_breaks, use_raw_strings, prefer_const_literals_to_create_immutables
import 'package:e_hospital/app/router/route_names.dart';
import 'package:e_hospital/app/theme/app_colors.dart';
import 'package:e_hospital/app/theme/app_text_styles.dart';
import 'package:e_hospital/shared/presentation/widgets/eh_avatar.dart';
import 'package:e_hospital/shared/presentation/widgets/eh_card.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class PatientDashboardScreen extends StatelessWidget {
  const PatientDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(
          title: Row(
            children: [
              const EhAvatar(name: 'John Doe', size: 40),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Hello, John!',
                      style: AppTextStyles.titleMedium
                          .copyWith(color: AppColors.white)),
                  Text('How are you feeling today?',
                      style: AppTextStyles.bodySmall
                          .copyWith(color: AppColors.white.withOpacity(0.8))),
                ],
              ),
            ],
          ),
          actions: [
            IconButton(
              icon: const Icon(Icons.notifications_outlined,
                  color: AppColors.white),
              onPressed: () => context.push(RouteNames.patientNotifications),
            ),
          ],
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Emergency Banner
              EhCard(
                color: AppColors.errorLight,
                onTap: () => context.push(RouteNames.patientAmbulance),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: AppColors.error,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(Icons.emergency,
                          color: AppColors.white, size: 28),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Emergency Ambulance',
                              style: AppTextStyles.titleMedium
                                  .copyWith(color: AppColors.error)),
                          const SizedBox(height: 4),
                          Text('Request 24/7 immediate assistance',
                              style: AppTextStyles.bodySmall),
                        ],
                      ),
                    ),
                    const Icon(Icons.chevron_right, color: AppColors.error),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              Text('Quick Services', style: AppTextStyles.headlineSmall),
              const SizedBox(height: 12),
              GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 1.3,
                children: [
                  _ServiceCard(
                    title: 'Find Doctors',
                    icon: Icons.medical_services,
                    color: AppColors.primary,
                    onTap: () => context.push(RouteNames.patientDoctorType),
                  ),
                  _ServiceCard(
                    title: 'Pharmacy',
                    icon: Icons.local_pharmacy,
                    color: AppColors.secondary,
                    onTap: () => context.push(RouteNames.patientPharmacy),
                  ),
                  _ServiceCard(
                    title: 'Appointments',
                    icon: Icons.calendar_month,
                    color: AppColors.info,
                    onTap: () => context.push(RouteNames.patientAppointments),
                  ),
                  _ServiceCard(
                    title: 'Consultations',
                    icon: Icons.chat_bubble_outline,
                    color: AppColors.success,
                    onTap: () => context.push(RouteNames.patientChats),
                  ),
                ],
              ),
            ],
          ),
        ),
        bottomNavigationBar: _PatientBottomNav(currentIndex: 0),
      );
}

class _ServiceCard extends StatelessWidget {
  const _ServiceCard({
    required this.title,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  final String title;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => EhCard(
        onTap: onTap,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: color, size: 28),
            ),
            const SizedBox(height: 8),
            Text(title, style: AppTextStyles.titleMedium),
          ],
        ),
      );
}

class _PatientBottomNav extends StatelessWidget {
  const _PatientBottomNav({required this.currentIndex});
  final int currentIndex;

  @override
  Widget build(BuildContext context) => BottomNavigationBar(
        currentIndex: currentIndex,
        type: BottomNavigationBarType.fixed,
        onTap: (index) {
          switch (index) {
            case 0:
              context.go(RouteNames.patientDashboard);
              break;
            case 1:
              context.go(RouteNames.patientAppointments);
              break;
            case 2:
              context.go(RouteNames.patientPharmacy);
              break;
            case 3:
              context.go(RouteNames.patientChats);
              break;
            case 4:
              context.go(RouteNames.patientMenu);
              break;
          }
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
              icon: Icon(Icons.calendar_today), label: 'Appointments'),
          BottomNavigationBarItem(
              icon: Icon(Icons.medication), label: 'Pharmacy'),
          BottomNavigationBarItem(icon: Icon(Icons.chat), label: 'Chats'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Menu'),
        ],
      );
}
