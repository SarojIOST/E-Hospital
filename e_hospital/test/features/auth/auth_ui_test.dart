import 'package:drift/native.dart';
import 'package:e_hospital/app/constants/app_strings.dart';
import 'package:e_hospital/core/di/injection_container.dart';
import 'package:e_hospital/database/app_database.dart';
import 'package:e_hospital/features/auth/presentation/screens/user_type_selection_screen.dart';
import 'package:e_hospital/features/auth/presentation/screens/welcome_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  setUp(() async {
    if (!sl.isRegistered<AppDatabase>()) {
      sl.registerSingleton<AppDatabase>(AppDatabase(NativeDatabase.memory()));
    }
    await initDependencyInjection();
  });

  group('Auth UI Tests', () {
    testWidgets('WelcomeScreen displays title and Get Started button',
        (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: WelcomeScreen(),
        ),
      );

      expect(find.text(AppStrings.welcomeTitle), findsOneWidget);
      expect(find.text(AppStrings.getStarted), findsOneWidget);
    });

    testWidgets('UserTypeSelectionScreen displays role cards', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: UserTypeSelectionScreen(),
        ),
      );

      expect(find.text('Patient'), findsOneWidget);
      expect(find.text('Doctor'), findsOneWidget);
      expect(find.text('Delivery Partner'), findsOneWidget);
    });
  });
}
