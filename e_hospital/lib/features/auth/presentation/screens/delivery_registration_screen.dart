// ignore_for_file: prefer_const_constructors, require_trailing_commas
import 'package:e_hospital/app/router/route_names.dart';
import 'package:e_hospital/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:e_hospital/features/auth/presentation/cubit/auth_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class DeliveryRegistrationScreen extends StatefulWidget {
  const DeliveryRegistrationScreen({super.key});

  @override
  State<DeliveryRegistrationScreen> createState() =>
      _DeliveryRegistrationScreenState();
}

class _DeliveryRegistrationScreenState
    extends State<DeliveryRegistrationScreen> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _vehTypeController = TextEditingController(text: 'Bike');
  final _vehNumController = TextEditingController(text: 'NY-5544');
  final _licController = TextEditingController(text: 'DL-11223344');

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _vehTypeController.dispose();
    _vehNumController.dispose();
    _licController.dispose();
    super.dispose();
  }

  void _register() {
    if (_nameController.text.isEmpty || _phoneController.text.isEmpty) return;
    context.read<AuthCubit>().registerDeliveryPartner(
        fullName: _nameController.text,
        email: _emailController.text,
        phone: _phoneController.text,
        vehicleType: _vehTypeController.text,
        vehicleNumber: _vehNumController.text,
        licenseNumber: _licController.text);
  }

  @override
  Widget build(BuildContext context) => BlocListener<AuthCubit, AuthState>(
        listener: (context, state) {
          if (state is Authenticated) {
            context.go(RouteNames.deliveryDashboard);
          }
        },
        child: Scaffold(
          appBar: AppBar(title: const Text('Delivery Partner Registration')),
          body: SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    TextField(
                      controller: _nameController,
                      decoration: const InputDecoration(labelText: 'Full Name'),
                    ),
                    const SizedBox(height: 16),
                    TextField(
                      controller: _emailController,
                      decoration:
                          const InputDecoration(labelText: 'Email Address'),
                    ),
                    const SizedBox(height: 16),
                    TextField(
                      controller: _phoneController,
                      decoration:
                          const InputDecoration(labelText: 'Phone Number'),
                    ),
                    const SizedBox(height: 16),
                    TextField(
                      controller: _vehTypeController,
                      decoration: const InputDecoration(
                          labelText: 'Vehicle Type (Bike/Car)'),
                    ),
                    const SizedBox(height: 16),
                    TextField(
                      controller: _vehNumController,
                      decoration:
                          const InputDecoration(labelText: 'Vehicle Number'),
                    ),
                    const SizedBox(height: 32),
                    ElevatedButton(
                      onPressed: _register,
                      child: const Text('Register Partner'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
}
