import 'package:e_hospital/app/router/app_router.dart';
import 'package:e_hospital/app/theme/app_theme.dart';
import 'package:flutter/material.dart';

class EHospitalApp extends StatefulWidget {
  const EHospitalApp({super.key});

  @override
  State<EHospitalApp> createState() => _EHospitalAppState();
}

class _EHospitalAppState extends State<EHospitalApp> {
  late final ValueNotifier<AppSessionState> _sessionNotifier;
  late final AppRouter _appRouter;

  @override
  void initState() {
    super.initState();
    _sessionNotifier = ValueNotifier(
      const AppSessionState(isAuthenticated: false),
    );
    _appRouter = AppRouter(sessionNotifier: _sessionNotifier);
  }

  @override
  void dispose() {
    _sessionNotifier.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => MaterialApp.router(
        title: 'E-Hospital',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        routerConfig: _appRouter.router,
      );
}
