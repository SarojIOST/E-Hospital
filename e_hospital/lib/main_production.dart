import 'package:e_hospital/app/app.dart';
import 'package:e_hospital/core/logging/app_logger.dart';
import 'package:flutter/material.dart';

/// Production entry point — no development flags active.
/// Build with: flutter build --dart-define=APP_DEBUG=false
void main() {
  WidgetsFlutterBinding.ensureInitialized();
  AppLogger.info('E-Hospital starting (production)');
  runApp(const EHospitalApp());
}
