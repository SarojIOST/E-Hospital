import 'package:drift/native.dart';
import 'package:e_hospital/core/di/injection_container.dart';
import 'package:e_hospital/database/app_database.dart';
import 'package:e_hospital/features/appointments/presentation/cubit/appointment_cubit.dart';
import 'package:e_hospital/features/patient/presentation/screens/patient_dashboard_screen.dart';
import 'package:e_hospital/features/patient/presentation/screens/patient_doctor_type_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  setUp(() async {
    if (!sl.isRegistered<AppDatabase>()) {
      sl.registerSingleton<AppDatabase>(AppDatabase(NativeDatabase.memory()));
    }
    await initDependencyInjection();
  });

  group('Patient UI Tests', () {
    testWidgets('PatientDashboardScreen renders header and quick services',
        (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: BlocProvider<AppointmentCubit>(
            create: (_) => sl<AppointmentCubit>(),
            child: const PatientDashboardScreen(),
          ),
        ),
      );

      expect(find.text('Hello, John!'), findsOneWidget);
      expect(find.text('Find Doctors'), findsOneWidget);
      expect(find.text('Emergency Ambulance'), findsOneWidget);
    });

    testWidgets('PatientDoctorTypeScreen renders doctor categories',
        (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: PatientDoctorTypeScreen(),
        ),
      );

      expect(find.text('General Physician'), findsOneWidget);
      expect(find.text('Cardiologist'), findsOneWidget);
    });
  });
}
