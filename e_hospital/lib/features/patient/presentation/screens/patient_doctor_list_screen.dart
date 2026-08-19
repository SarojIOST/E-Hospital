// ignore_for_file: prefer_const_constructors, require_trailing_commas, lines_longer_than_80_chars, unnecessary_breaks, use_raw_strings, prefer_const_literals_to_create_immutables
import 'package:e_hospital/app/router/route_names.dart';
import 'package:e_hospital/app/theme/app_colors.dart';
import 'package:e_hospital/app/theme/app_text_styles.dart';
import 'package:e_hospital/features/appointments/presentation/cubit/appointment_cubit.dart';
import 'package:e_hospital/features/appointments/presentation/cubit/appointment_state.dart';
import 'package:e_hospital/shared/presentation/widgets/eh_app_bar.dart';
import 'package:e_hospital/shared/presentation/widgets/eh_avatar.dart';
import 'package:e_hospital/shared/presentation/widgets/eh_card.dart';
import 'package:e_hospital/shared/presentation/widgets/eh_loading.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class PatientDoctorListScreen extends StatefulWidget {
  const PatientDoctorListScreen({this.doctorType, super.key});

  final String? doctorType;

  @override
  State<PatientDoctorListScreen> createState() =>
      _PatientDoctorListScreenState();
}

class _PatientDoctorListScreenState extends State<PatientDoctorListScreen> {
  @override
  void initState() {
    super.initState();
    context.read<AppointmentCubit>().loadDoctors(widget.doctorType);
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: EhAppBar(title: widget.doctorType ?? 'All Doctors'),
        body: BlocBuilder<AppointmentCubit, AppointmentState>(
          builder: (context, state) {
            if (state is AppointmentLoading) {
              return const EhLoading(message: 'Finding doctors...');
            }
            if (state is DoctorListLoaded) {
              if (state.doctors.isEmpty) {
                return const Center(
                    child: Text('No doctors available in this category'));
              }
              return ListView.separated(
                padding: const EdgeInsets.all(16),
                itemCount: state.doctors.length,
                separatorBuilder: (_, __) => const SizedBox(height: 12),
                itemBuilder: (context, index) {
                  final doc = state.doctors[index];
                  return EhCard(
                    onTap: () => context.push(
                      RouteNames.patientDoctorList, // or detail
                      extra: {'doctorId': doc.id},
                    ),
                    child: Row(
                      children: [
                        EhAvatar(
                            name: doc.doctorName ?? 'Dr. Specialist', size: 54),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(doc.doctorName ?? 'Dr. Sarah Smith',
                                  style: AppTextStyles.titleLarge),
                              Text('${doc.doctorType} • ${doc.qualification}',
                                  style: AppTextStyles.bodySmall),
                              const SizedBox(height: 4),
                              Row(
                                children: [
                                  const Icon(Icons.star,
                                      size: 16, color: AppColors.warning),
                                  const SizedBox(width: 4),
                                  Text('${doc.rating}',
                                      style: AppTextStyles.labelMedium),
                                  const SizedBox(width: 12),
                                  Text('\${doc.consultationFee}',
                                      style: AppTextStyles.titleMedium
                                          .copyWith(color: AppColors.primary)),
                                ],
                              ),
                            ],
                          ),
                        ),
                        const Icon(Icons.chevron_right),
                      ],
                    ),
                  );
                },
              );
            }
            return const Center(child: Text('Failed to load doctors'));
          },
        ),
      );
}
