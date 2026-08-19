// ignore_for_file: prefer_const_constructors, require_trailing_commas, lines_longer_than_80_chars, unnecessary_breaks, use_raw_strings, prefer_const_literals_to_create_immutables
import 'package:e_hospital/app/router/route_names.dart';
import 'package:e_hospital/app/theme/app_colors.dart';
import 'package:e_hospital/app/theme/app_text_styles.dart';
import 'package:e_hospital/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:e_hospital/shared/presentation/widgets/eh_app_bar.dart';
import 'package:e_hospital/shared/presentation/widgets/eh_avatar.dart';
import 'package:e_hospital/shared/presentation/widgets/eh_button.dart';
import 'package:e_hospital/shared/presentation/widgets/eh_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class PatientMenuScreen extends StatelessWidget {
  const PatientMenuScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: const EhAppBar(
            title: 'My Profile & Settings', showBackButton: false),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              EhCard(
                child: Row(
                  children: [
                    const EhAvatar(name: 'John Doe', size: 60),
                    const SizedBox(width: 16),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('John Doe', style: AppTextStyles.headlineSmall),
                        Text('patient@ehospital.com',
                            style: AppTextStyles.bodySmall),
                        Text('+91 12345 67890', style: AppTextStyles.bodySmall),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              EhCard(
                onTap: () {},
                child: Row(
                  children: const [
                    Icon(Icons.medical_information, color: AppColors.primary),
                    SizedBox(width: 16),
                    Text('Medical Records & History'),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              EhCard(
                onTap: () {},
                child: Row(
                  children: const [
                    Icon(Icons.contact_phone, color: AppColors.secondary),
                    SizedBox(width: 16),
                    Text('Emergency Contacts'),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              EhButton(
                text: 'LOGOUT',
                color: AppColors.error,
                onPressed: () {
                  context.read<AuthCubit>().logout();
                  context.go(RouteNames.welcome);
                },
              ),
            ],
          ),
        ),
      );
}
