// ignore_for_file: prefer_const_constructors, require_trailing_commas, lines_longer_than_80_chars, unnecessary_breaks, use_raw_strings, prefer_const_literals_to_create_immutables
import 'package:e_hospital/app/theme/app_colors.dart';
import 'package:e_hospital/app/theme/app_text_styles.dart';
import 'package:e_hospital/core/constants/app_constants.dart';
import 'package:e_hospital/features/pharmacy/presentation/cubit/pharmacy_cubit.dart';
import 'package:e_hospital/features/pharmacy/presentation/cubit/pharmacy_state.dart';
import 'package:e_hospital/shared/presentation/widgets/eh_app_bar.dart';
import 'package:e_hospital/shared/presentation/widgets/eh_button.dart';
import 'package:e_hospital/shared/presentation/widgets/eh_card.dart';
import 'package:e_hospital/shared/presentation/widgets/eh_loading.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PatientPharmacyScreen extends StatefulWidget {
  const PatientPharmacyScreen({super.key});

  @override
  State<PatientPharmacyScreen> createState() => _PatientPharmacyScreenState();
}

class _PatientPharmacyScreenState extends State<PatientPharmacyScreen> {
  @override
  void initState() {
    super.initState();
    context.read<PharmacyCubit>().loadMedicines();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar:
            const EhAppBar(title: 'Pharmacy Catalog', showBackButton: false),
        body: BlocConsumer<PharmacyCubit, PharmacyState>(
          listener: (context, state) {
            if (state is OrderPlacedState) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                    content: Text('Pharmacy order placed successfully!')),
              );
            }
          },
          builder: (context, state) {
            if (state is PharmacyLoading) {
              return const EhLoading(message: 'Fetching medicines...');
            }
            if (state is MedicinesLoaded) {
              return ListView.separated(
                padding: const EdgeInsets.all(16),
                itemCount: state.medicines.length,
                separatorBuilder: (_, __) => const SizedBox(height: 12),
                itemBuilder: (context, index) {
                  final m = state.medicines[index];
                  return EhCard(
                    child: Row(
                      children: [
                        Container(
                          width: 50,
                          height: 50,
                          decoration: BoxDecoration(
                            color: AppColors.secondaryLight,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: const Icon(Icons.medication,
                              color: AppColors.secondary),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(m.name, style: AppTextStyles.titleMedium),
                              Text(m.category, style: AppTextStyles.bodySmall),
                              const SizedBox(height: 4),
                              Text('\${m.price}',
                                  style: AppTextStyles.titleLarge
                                      .copyWith(color: AppColors.primary)),
                            ],
                          ),
                        ),
                        EhButton(
                          text: 'Buy',
                          onPressed: () {
                            context.read<PharmacyCubit>().placeOrder(
                              patientId: AppConstants.seedPatientUserId,
                              deliveryAddress: '123 Metro Ave',
                              items: [
                                (medicineId: m.id, quantity: 1, price: m.price)
                              ],
                            );
                          },
                        ),
                      ],
                    ),
                  );
                },
              );
            }
            return const Center(child: Text('No medicines found'));
          },
        ),
      );
}
