// ignore_for_file: prefer_const_constructors, require_trailing_commas
import 'package:e_hospital/app/router/route_names.dart';
import 'package:e_hospital/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class DoctorRegistrationScreen extends StatefulWidget {
  const DoctorRegistrationScreen({super.key});

  @override
  State<DoctorRegistrationScreen> createState() =>
      _DoctorRegistrationScreenState();
}

class _DoctorRegistrationScreenState extends State<DoctorRegistrationScreen> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _specController = TextEditingController(text: 'General');
  final _qualController = TextEditingController(text: 'MBBS, MD');
  final _expController = TextEditingController(text: '5');
  final _hospController = TextEditingController(text: 'City Central Hospital');
  final _feeController = TextEditingController(text: '50');

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _specController.dispose();
    _qualController.dispose();
    _expController.dispose();
    _hospController.dispose();
    _feeController.dispose();
    super.dispose();
  }

  void _register() {
    if (_nameController.text.isEmpty || _phoneController.text.isEmpty) return;
    context.read<AuthBloc>().add(
          AuthDoctorRegisterRequested(
            fullName: _nameController.text,
            email: _emailController.text,
            phone: _phoneController.text,
            doctorType: _specController.text,
            qualification: _qualController.text,
            experienceYears: int.tryParse(_expController.text) ?? 5,
            hospitalName: _hospController.text,
            consultationFee: double.tryParse(_feeController.text) ?? 50.0,
          ),
        );
  }

  @override
  Widget build(BuildContext context) => BlocListener<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state is Authenticated) {
            context.go(RouteNames.doctorDashboard);
          }
        },
        child: Scaffold(
          appBar: AppBar(title: const Text('Doctor Registration')),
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
                      controller: _specController,
                      decoration: const InputDecoration(
                          labelText: 'Specialization / Type'),
                    ),
                    const SizedBox(height: 16),
                    TextField(
                      controller: _qualController,
                      decoration:
                          const InputDecoration(labelText: 'Qualification'),
                    ),
                    const SizedBox(height: 16),
                    TextField(
                      controller: _hospController,
                      decoration:
                          const InputDecoration(labelText: 'Hospital Name'),
                    ),
                    const SizedBox(height: 32),
                    ElevatedButton(
                      onPressed: _register,
                      child: const Text('Submit Application'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
}
