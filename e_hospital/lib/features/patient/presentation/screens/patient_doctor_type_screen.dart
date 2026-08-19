// ignore_for_file: prefer_const_constructors, require_trailing_commas, lines_longer_than_80_chars, unnecessary_breaks, use_raw_strings, prefer_const_literals_to_create_immutables
import 'package:e_hospital/app/router/route_names.dart';
import 'package:e_hospital/app/theme/app_colors.dart';
import 'package:e_hospital/app/theme/app_text_styles.dart';
import 'package:e_hospital/shared/presentation/widgets/eh_app_bar.dart';
import 'package:e_hospital/shared/presentation/widgets/eh_card.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class PatientDoctorTypeScreen extends StatelessWidget {
  const PatientDoctorTypeScreen({super.key});

  static const categories = [
    ('General Physician', Icons.medical_information, AppColors.primary),
    ('Cardiologist', Icons.favorite, AppColors.error),
    ('Dentist', Icons.clean_hands, AppColors.secondary),
    ('Pediatrician', Icons.child_care, AppColors.info),
    ('Neurologist', Icons.psychology, AppColors.warning),
    ('Orthopedic', Icons.accessibility_new, AppColors.success),
  ];

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: const EhAppBar(title: 'Doctor Categories'),
        body: GridView.builder(
          padding: const EdgeInsets.all(16),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 1.2,
          ),
          itemCount: categories.length,
          itemBuilder: (context, index) {
            final cat = categories[index];
            return EhCard(
              onTap: () => context.push(
                RouteNames.patientDoctorList,
                extra: {'type': cat.$1},
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(cat.$2, size: 36, color: cat.$3),
                  const SizedBox(height: 8),
                  Text(
                    cat.$1,
                    style: AppTextStyles.titleMedium,
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            );
          },
        ),
      );
}
