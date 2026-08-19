import 'package:e_hospital/app/router/app_router.dart';
import 'package:e_hospital/app/theme/app_theme.dart';
import 'package:e_hospital/core/di/injection_container.dart';
import 'package:e_hospital/features/ambulance/presentation/cubit/ambulance_cubit.dart';
import 'package:e_hospital/features/appointments/presentation/cubit/appointment_cubit.dart';
import 'package:e_hospital/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:e_hospital/features/chat/presentation/cubit/chat_cubit.dart';
import 'package:e_hospital/features/pharmacy/presentation/cubit/pharmacy_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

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
  Widget build(BuildContext context) => MultiBlocProvider(
        providers: [
          BlocProvider<AuthCubit>(create: (_) => sl<AuthCubit>()),
          BlocProvider<AppointmentCubit>(create: (_) => sl<AppointmentCubit>()),
          BlocProvider<PharmacyCubit>(create: (_) => sl<PharmacyCubit>()),
          BlocProvider<AmbulanceCubit>(create: (_) => sl<AmbulanceCubit>()),
          BlocProvider<ChatCubit>(create: (_) => sl<ChatCubit>()),
        ],
        child: MaterialApp.router(
          title: 'E-Hospital',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light,
          routerConfig: _appRouter.router,
        ),
      );
}
