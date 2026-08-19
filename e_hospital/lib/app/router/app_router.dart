import 'package:e_hospital/app/config/app_config.dart';
import 'package:e_hospital/app/router/route_names.dart';
import 'package:e_hospital/core/logging/app_logger.dart';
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
        _p(RouteNames.splash, 'Splash'),
        _p(RouteNames.welcome, 'Welcome'),
        _p(RouteNames.userTypeSelection, 'Select Role'),
        _p(RouteNames.patientLogin, 'Patient Login'),
        _p(RouteNames.patientRegistration, 'Patient Registration'),
        _p(RouteNames.doctorLogin, 'Doctor Login'),
        _p(RouteNames.doctorRegistration, 'Doctor Registration'),
        _p(RouteNames.deliveryLogin, 'Delivery Login'),
        _p(RouteNames.deliveryRegistration, 'Delivery Registration'),
        _p(RouteNames.otpVerification, 'OTP Verification'),
        _p(RouteNames.patientDashboard, 'Patient Dashboard'),
        _p(RouteNames.patientAmbulance, 'Ambulance Request'),
        _p(RouteNames.patientDoctorType, 'Doctor Type'),
        _p(RouteNames.patientDoctorList, 'Doctors'),
        _p(RouteNames.patientChats, 'Chats'),
        _p(RouteNames.patientAppointments, 'Appointments'),
        _p(RouteNames.patientPharmacy, 'Pharmacy'),
        _p(RouteNames.patientNotifications, 'Notifications'),
        _p(RouteNames.patientMenu, 'Menu'),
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
