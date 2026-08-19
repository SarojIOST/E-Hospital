import 'package:e_hospital/app/app.dart';
import 'package:e_hospital/core/logging/app_logger.dart';
import 'package:flutter/material.dart';

/// Development entry point.
/// Run with: flutter run --dart-define=APP_DEBUG=true
void main() {
  WidgetsFlutterBinding.ensureInitialized();
  AppLogger.info('E-Hospital starting (development mode)');
  runApp(const EHospitalApp());
}
