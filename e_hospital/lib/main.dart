import 'package:e_hospital/app/app.dart';
import 'package:e_hospital/core/di/injection_container.dart';
import 'package:e_hospital/core/logging/app_logger.dart';
import 'package:flutter/material.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  AppLogger.info('Starting E-Hospital in DEVELOPMENT mode');
  await initDependencyInjection();
  runApp(const EHospitalApp());
}
