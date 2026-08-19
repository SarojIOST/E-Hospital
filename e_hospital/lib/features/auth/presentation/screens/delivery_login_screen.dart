// ignore_for_file: prefer_const_constructors, require_trailing_commas
import 'package:e_hospital/app/router/route_names.dart';
import 'package:e_hospital/app/theme/app_text_styles.dart';
import 'package:e_hospital/core/constants/app_constants.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class DeliveryLoginScreen extends StatefulWidget {
  const DeliveryLoginScreen({super.key});

  @override
  State<DeliveryLoginScreen> createState() => _DeliveryLoginScreenState();
}

class _DeliveryLoginScreenState extends State<DeliveryLoginScreen> {
  final _phoneController =
      TextEditingController(text: AppConstants.demoDeliveryPhone);

  @override
  void dispose() {
    _phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Delivery Partner Login')),
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'Delivery Partner Sign In',
                  style: AppTextStyles.headlineMedium,
                ),
                const SizedBox(height: 8),
                Text(
                  'Enter mobile number to view pharmacy delivery requests',
                  style: AppTextStyles.bodyMedium,
                ),
                const SizedBox(height: 24),
                TextField(
                  controller: _phoneController,
                  keyboardType: TextInputType.phone,
                  decoration: const InputDecoration(
                    labelText: 'Mobile Number',
                    prefixIcon: Icon(Icons.local_shipping),
                  ),
                ),
                const SizedBox(height: 24),
                ElevatedButton(
                  onPressed: () => context.push(
                    RouteNames.otpVerification,
                    extra: {
                      'phone': _phoneController.text,
                      'role': 'deliveryPartner'
                    },
                  ),
                  child: const Text('Send OTP'),
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text('Want to join as Partner? '),
                    TextButton(
                      onPressed: () =>
                          context.push(RouteNames.deliveryRegistration),
                      child: const Text('Register'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      );
}
