// ignore_for_file: do_not_use_environment
class AppConfig {
  const AppConfig._();
  static const bool isDevelopment = bool.fromEnvironment('APP_DEBUG');
  static const bool showDevResetButton = isDevelopment;
  static const bool enableTestOtpOverride =
      bool.fromEnvironment('ENABLE_TEST_OTP');
  static const bool showDoctorApprovalToggle = isDevelopment;
  static const String appName = 'E-Hospital';
  static const String appVersion = '1.0.0';
  static const String bundleId = 'com.ehospital';
  static const String databaseName = 'e_hospital.db';
  static const int databaseVersion = 1;
  static const int otpLength = 6;
  static const int otpExpirySeconds = 300;
  static const int otpResendCooldownSeconds = 30;
  static const int otpMaxAttempts = 3;
  static const int otpLockoutMinutes = 15;
  static const String sessionUserIdKey = 'session_user_id';
  static const String sessionRoleKey = 'session_role';
  static const String sessionTokenKey = 'session_token';
}
