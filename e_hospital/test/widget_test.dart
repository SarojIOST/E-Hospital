import 'package:e_hospital/app/app.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('App smoke test', (tester) async {
    await tester.pumpWidget(const EHospitalApp());
    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
