import 'package:drift/native.dart';
import 'package:e_hospital/app/app.dart';
import 'package:e_hospital/core/di/injection_container.dart';
import 'package:e_hospital/database/app_database.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  setUp(() async {
    if (!sl.isRegistered<AppDatabase>()) {
      sl.registerSingleton<AppDatabase>(AppDatabase(NativeDatabase.memory()));
    }
    await initDependencyInjection();
  });

  testWidgets('App smoke test', (tester) async {
    await tester.pumpWidget(const EHospitalApp());
    await tester.pump(const Duration(seconds: 3));
    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
