// ignore_for_file: prefer_const_constructors, require_trailing_commas, lines_longer_than_80_chars, unnecessary_breaks, use_raw_strings, prefer_const_literals_to_create_immutables
import 'package:e_hospital/app/theme/app_colors.dart';
import 'package:e_hospital/app/theme/app_text_styles.dart';
import 'package:e_hospital/core/constants/app_constants.dart';
import 'package:e_hospital/features/ambulance/presentation/cubit/ambulance_cubit.dart';
import 'package:e_hospital/features/ambulance/presentation/cubit/ambulance_state.dart';
import 'package:e_hospital/shared/presentation/widgets/eh_app_bar.dart';
import 'package:e_hospital/shared/presentation/widgets/eh_button.dart';
import 'package:e_hospital/shared/presentation/widgets/eh_card.dart';
import 'package:e_hospital/shared/presentation/widgets/eh_loading.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PatientAmbulanceScreen extends StatelessWidget {
  const PatientAmbulanceScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: const EhAppBar(title: 'Emergency Ambulance 108'),
        body: Padding(
          padding: const EdgeInsets.all(24),
          child: BlocConsumer<AmbulanceCubit, AmbulanceState>(
            listener: (context, state) {
              if (state is AmbulanceRequestedState) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                      content: Text(
                          'Ambulance Dispatched! Driver: ${state.request.assignedDriverName}')),
                );
              }
            },
            builder: (context, state) {
              if (state is AmbulanceLoading) {
                return const EhLoading(
                    message: 'Dispatching nearest ambulance...');
              }
              if (state is AmbulanceRequestedState) {
                return Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.airport_shuttle,
                        size: 80, color: AppColors.error),
                    const SizedBox(height: 16),
                    Text('Ambulance En Route',
                        style: AppTextStyles.headlineMedium),
                    const SizedBox(height: 8),
                    Text('Driver: ${state.request.assignedDriverName}',
                        style: AppTextStyles.titleMedium),
                    Text('Phone: ${state.request.driverPhone}',
                        style: AppTextStyles.bodyMedium),
                    const SizedBox(height: 32),
                    EhCard(
                      color: AppColors.primaryLight,
                      child: Row(
                        children: const [
                          Icon(Icons.timer, color: AppColors.primary),
                          SizedBox(width: 12),
                          Text('Estimated Arrival: 8 Mins'),
                        ],
                      ),
                    ),
                  ],
                );
              }
              return Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Icon(Icons.emergency,
                      size: 100, color: AppColors.error),
                  const SizedBox(height: 24),
                  Text('Need Emergency Help?',
                      style: AppTextStyles.headlineLarge,
                      textAlign: TextAlign.center),
                  const SizedBox(height: 12),
                  Text(
                    'Pressing the button below dispatches the nearest medical ambulance to your GPS location.',
                    style: AppTextStyles.bodyMedium,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 48),
                  EhButton(
                    text: 'REQUEST AMBULANCE NOW',
                    color: AppColors.error,
                    onPressed: () {
                      context.read<AmbulanceCubit>().requestAmbulance(
                            patientId: AppConstants.seedPatientUserId,
                            pickupLat: 40.7128,
                            pickupLng: -74.0060,
                            pickupAddress: 'Current GPS Location',
                          );
                    },
                  ),
                ],
              );
            },
          ),
        ),
      );
}
