import 'package:e_hospital/app/config/app_config.dart';
import 'package:e_hospital/app/router/route_names.dart';
import 'package:e_hospital/core/logging/app_logger.dart';
import 'package:e_hospital/features/auth/presentation/screens/delivery_login_screen.dart';
import 'package:e_hospital/features/auth/presentation/screens/delivery_registration_screen.dart';
import 'package:e_hospital/features/auth/presentation/screens/doctor_login_screen.dart';
import 'package:e_hospital/features/auth/presentation/screens/doctor_registration_screen.dart';
import 'package:e_hospital/features/auth/presentation/screens/otp_verification_screen.dart';
import 'package:e_hospital/features/auth/presentation/screens/patient_login_screen.dart';
import 'package:e_hospital/features/auth/presentation/screens/patient_registration_screen.dart';
import 'package:e_hospital/features/auth/presentation/screens/splash_screen.dart';
import 'package:e_hospital/features/auth/presentation/screens/user_type_selection_screen.dart';
import 'package:e_hospital/features/auth/presentation/screens/welcome_screen.dart';
import 'package:e_hospital/features/patient/presentation/screens/patient_ambulance_screen.dart';
import 'package:e_hospital/features/patient/presentation/screens/patient_appointments_screen.dart';
import 'package:e_hospital/features/patient/presentation/screens/patient_chats_screen.dart';
import 'package:e_hospital/features/patient/presentation/screens/patient_dashboard_screen.dart';
import 'package:e_hospital/features/patient/presentation/screens/patient_doctor_list_screen.dart';
import 'package:e_hospital/features/patient/presentation/screens/patient_doctor_type_screen.dart';
import 'package:e_hospital/features/patient/presentation/screens/patient_menu_screen.dart';
import 'package:e_hospital/features/patient/presentation/screens/patient_pharmacy_screen.dart';
import 'package:e_hospital/shared/domain/enums/user_role.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AppSessionState {
  const AppSessionState({required this.isAuthenticated, this.role});
  final bool isAuthenticated;
  final UserRole? role;
}

class EhPlaceholderPage extends StatelessWidget {
  const EhPlaceholderPage({required this.title, super.key});
  final String title;
  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: Text(title)),
        body: Center(child: Text(title)),
      );
}

class AppRouter {
  AppRouter({required this.sessionNotifier});
  final ValueNotifier<AppSessionState> sessionNotifier;

  late final GoRouter router = GoRouter(
    initialLocation: RouteNames.splash,
    refreshListenable: sessionNotifier,
    debugLogDiagnostics: AppConfig.isDevelopment,
    redirect: _guard,
    routes: _buildRoutes(),
  );

  String? _guard(BuildContext context, GoRouterState state) {
    final session = sessionNotifier.value;
    final location = state.matchedLocation;
    final isAuth = _isAuthRoute(location);
    if (!session.isAuthenticated && !isAuth) {
      AppLogger.warning('Unauthenticated: $location');
      return RouteNames.welcome;
    }
    if (session.isAuthenticated && isAuth && location != RouteNames.splash) {
      return _dashboardForRole(session.role);
    }
    if (session.isAuthenticated) {
      if (!_isRouteAllowedForRole(location, session.role)) {
        AppLogger.warning('Role ${session.role} blocked: $location');
        return _dashboardForRole(session.role);
      }
    }
    return null;
  }

  static bool _isAuthRoute(String loc) =>
      loc == RouteNames.splash ||
      loc == RouteNames.welcome ||
      loc == RouteNames.userTypeSelection ||
      loc == RouteNames.patientLogin ||
      loc == RouteNames.doctorLogin ||
      loc == RouteNames.deliveryLogin ||
      loc == RouteNames.otpVerification ||
      loc == RouteNames.patientRegistration ||
      loc == RouteNames.doctorRegistration ||
      loc == RouteNames.deliveryRegistration;

  static String _dashboardForRole(UserRole? role) => switch (role) {
        UserRole.patient => RouteNames.patientDashboard,
        UserRole.doctor => RouteNames.doctorDashboard,
        UserRole.deliveryPartner => RouteNames.deliveryDashboard,
        null => RouteNames.welcome,
      };

  static bool _isRouteAllowedForRole(String loc, UserRole? role) {
    if (role == null) return false;
    if (loc.startsWith('/patient') && role != UserRole.patient) return false;
    if (loc.startsWith('/doctor') && role != UserRole.doctor) return false;
    if (loc.startsWith('/delivery') && role != UserRole.deliveryPartner) {
      return false;
    }
    return true;
  }

  GoRoute _p(String path, String title) =>
      GoRoute(path: path, builder: (_, __) => EhPlaceholderPage(title: title));

  List<RouteBase> _buildRoutes() => [
        GoRoute(
          path: RouteNames.splash,
          builder: (_, __) => const SplashScreen(),
        ),
        GoRoute(
          path: RouteNames.welcome,
          builder: (_, __) => const WelcomeScreen(),
        ),
        GoRoute(
          path: RouteNames.userTypeSelection,
          builder: (_, __) => const UserTypeSelectionScreen(),
        ),
        GoRoute(
          path: RouteNames.patientLogin,
          builder: (_, __) => const PatientLoginScreen(),
        ),
        GoRoute(
          path: RouteNames.patientRegistration,
          builder: (_, __) => const PatientRegistrationScreen(),
        ),
        GoRoute(
          path: RouteNames.doctorLogin,
          builder: (_, __) => const DoctorLoginScreen(),
        ),
        GoRoute(
          path: RouteNames.doctorRegistration,
          builder: (_, __) => const DoctorRegistrationScreen(),
        ),
        GoRoute(
          path: RouteNames.deliveryLogin,
          builder: (_, __) => const DeliveryLoginScreen(),
        ),
        GoRoute(
          path: RouteNames.deliveryRegistration,
          builder: (_, __) => const DeliveryRegistrationScreen(),
        ),
        GoRoute(
          path: RouteNames.otpVerification,
          builder: (_, state) {
            final extra = state.extra as Map<String, String>? ?? {};
            return OtpVerificationScreen(
              phone: extra['phone'] ?? '+911234567890',
              role: extra['role'] ?? 'patient',
            );
          },
        ),
        GoRoute(
          path: RouteNames.patientDashboard,
          builder: (_, __) => const PatientDashboardScreen(),
        ),
        GoRoute(
          path: RouteNames.patientAmbulance,
          builder: (_, __) => const PatientAmbulanceScreen(),
        ),
        GoRoute(
          path: RouteNames.patientDoctorType,
          builder: (_, __) => const PatientDoctorTypeScreen(),
        ),
        GoRoute(
          path: RouteNames.patientDoctorList,
          builder: (_, state) {
            final extra = state.extra as Map<String, String>? ?? {};
            return PatientDoctorListScreen(doctorType: extra['type']);
          },
        ),
        GoRoute(
          path: RouteNames.patientAppointments,
          builder: (_, __) => const PatientAppointmentsScreen(),
        ),
        GoRoute(
          path: RouteNames.patientPharmacy,
          builder: (_, __) => const PatientPharmacyScreen(),
        ),
        GoRoute(
          path: RouteNames.patientChats,
          builder: (_, __) => const PatientChatsScreen(),
        ),
        GoRoute(
          path: RouteNames.patientMenu,
          builder: (_, __) => const PatientMenuScreen(),
        ),
        _p(RouteNames.patientNotifications, 'Notifications'),
        _p(RouteNames.doctorDashboard, 'Doctor Dashboard'),
        _p(RouteNames.doctorVerificationPending, 'Verification Pending'),
        _p(RouteNames.doctorAppointments, 'Doctor Appointments'),
        _p(RouteNames.doctorPatients, 'Patients'),
        _p(RouteNames.doctorBlockDate, 'Block Date'),
        _p(RouteNames.doctorChats, 'Doctor Chats'),
        _p(RouteNames.doctorNotifications, 'Doctor Notifications'),
        _p(RouteNames.doctorLabs, 'Labs'),
        _p(RouteNames.doctorPharmacy, 'Doctor Pharmacy'),
        _p(RouteNames.deliveryDashboard, 'Delivery Dashboard'),
        _p(RouteNames.deliveryNotifications, 'Delivery Notifications'),
        _p(RouteNames.subscriptionPlans, 'Subscription Plans'),
      ];
}
