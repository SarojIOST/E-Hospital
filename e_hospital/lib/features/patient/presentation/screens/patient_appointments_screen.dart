// ignore_for_file: prefer_const_constructors, require_trailing_commas, lines_longer_than_80_chars, unnecessary_breaks, use_raw_strings, prefer_const_literals_to_create_immutables
import 'package:e_hospital/app/theme/app_colors.dart';
import 'package:e_hospital/app/theme/app_text_styles.dart';
import 'package:e_hospital/core/constants/app_constants.dart';
import 'package:e_hospital/features/appointments/presentation/cubit/appointment_cubit.dart';
import 'package:e_hospital/features/appointments/presentation/cubit/appointment_state.dart';
import 'package:e_hospital/shared/presentation/widgets/eh_app_bar.dart';
import 'package:e_hospital/shared/presentation/widgets/eh_badge.dart';
import 'package:e_hospital/shared/presentation/widgets/eh_card.dart';
import 'package:e_hospital/shared/presentation/widgets/eh_loading.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PatientAppointmentsScreen extends StatefulWidget {
  const PatientAppointmentsScreen({super.key});

  @override
  State<PatientAppointmentsScreen> createState() =>
      _PatientAppointmentsScreenState();
}

class _PatientAppointmentsScreenState extends State<PatientAppointmentsScreen> {
  @override
  void initState() {
    super.initState();
    context.read<AppointmentCubit>().loadUserAppointments(
          AppConstants.seedPatientUserId,
          'patient',
        );
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: const EhAppBar(title: 'My Appointments', showBackButton: false),
        body: BlocBuilder<AppointmentCubit, AppointmentState>(
          builder: (context, state) {
            if (state is AppointmentLoading) {
              return const EhLoading(message: 'Loading appointments...');
            }
            if (state is AppointmentsLoaded) {
              if (state.appointments.isEmpty) {
                return const Center(child: Text('No appointments booked yet'));
              }
              return ListView.separated(
                padding: const EdgeInsets.all(16),
                itemCount: state.appointments.length,
                separatorBuilder: (_, __) => const SizedBox(height: 12),
                itemBuilder: (context, index) {
                  final a = state.appointments[index];
                  return EhCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(a.doctorType,
                                style: AppTextStyles.titleMedium),
                            EhBadge(text: a.status),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            const Icon(Icons.access_time,
                                size: 16, color: AppColors.primary),
                            const SizedBox(width: 6),
                            Text(
                                '${a.timeSlot} • ${a.appointmentDate.day}/${a.appointmentDate.month}/${a.appointmentDate.year}',
                                style: AppTextStyles.bodyMedium),
                          ],
                        ),
                      ],
                    ),
                  );
                },
              );
            }
            return const Center(child: Text('No appointments found'));
          },
        ),
      );
}
