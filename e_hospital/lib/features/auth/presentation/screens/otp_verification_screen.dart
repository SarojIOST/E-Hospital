// ignore_for_file: prefer_const_constructors, require_trailing_commas
import 'package:e_hospital/app/router/route_names.dart';
import 'package:e_hospital/app/theme/app_colors.dart';
import 'package:e_hospital/app/theme/app_text_styles.dart';
import 'package:e_hospital/core/constants/app_constants.dart';
import 'package:e_hospital/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:e_hospital/features/auth/presentation/cubit/auth_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:pinput/pinput.dart';

class OtpVerificationScreen extends StatefulWidget {
  const OtpVerificationScreen(
      {required this.phone, required this.role, super.key});

  final String phone;
  final String role;

  @override
  State<OtpVerificationScreen> createState() => _OtpVerificationScreenState();
}

class _OtpVerificationScreenState extends State<OtpVerificationScreen> {
  final _pinController = TextEditingController(text: AppConstants.demoTestOtp);

  @override
  void dispose() {
    _pinController.dispose();
    super.dispose();
  }

  void _verifyOtp() {
    context.read<AuthCubit>().loginWithPhone(widget.phone, _pinController.text);
  }

  @override
  Widget build(BuildContext context) => BlocListener<AuthCubit, AuthState>(
        listener: (context, state) {
          if (state is Authenticated) {
            final role = state.user.role.name;
            if (role == 'patient') {
              context.go(RouteNames.patientDashboard);
            } else if (role == 'doctor') {
              context.go(RouteNames.doctorDashboard);
            } else {
              context.go(RouteNames.deliveryDashboard);
            }
          } else if (state is AuthFailure) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message)),
            );
          }
        },
        child: Scaffold(
          appBar: AppBar(title: const Text('OTP Verification')),
          body: SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    'Verify Phone Number',
                    style: AppTextStyles.headlineMedium,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Enter code sent to ${widget.phone}',
                    style: AppTextStyles.bodyMedium,
                  ),
                  const SizedBox(height: 32),
                  Pinput(
                    length: 6,
                    controller: _pinController,
                    onCompleted: (_) => _verifyOtp(),
                    defaultPinTheme: PinTheme(
                      width: 48,
                      height: 52,
                      textStyle: AppTextStyles.headlineSmall,
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: AppColors.border),
                      ),
                    ),
                  ),
                  const SizedBox(height: 32),
                  BlocBuilder<AuthCubit, AuthState>(
                    builder: (context, state) {
                      if (state is AuthLoading) {
                        return const Center(child: CircularProgressIndicator());
                      }
                      return ElevatedButton(
                        onPressed: _verifyOtp,
                        child: const Text('Verify & Continue'),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      );
}
