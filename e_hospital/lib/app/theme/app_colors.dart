import 'package:flutter/material.dart';

/// E-Hospital design system colour palette.
/// Values to be refined after Figma inspection.
class AppColors {
  const AppColors._();

  // Primary brand
  static const Color primary = Color(0xFF1A73E8);
  static const Color primaryDark = Color(0xFF1557B0);
  static const Color primaryLight = Color(0xFFE8F0FE);

  // Secondary / Accent
  static const Color secondary = Color(0xFF34A853);
  static const Color secondaryLight = Color(0xFFE6F4EA);

  // Aliases for error and info
  static const Color error = danger;
  static const Color errorLight = dangerLight;
  static const Color info = primary;
  static const Color infoLight = primaryLight;

  // Emergency / Danger
  static const Color danger = Color(0xFFE53935);
  static const Color dangerLight = Color(0xFFFFEBEE);

  // Warning
  static const Color warning = Color(0xFFFB8C00);
  static const Color warningLight = Color(0xFFFFF3E0);

  // Success
  static const Color success = Color(0xFF2E7D32);
  static const Color successLight = Color(0xFFE8F5E9);

  // Neutrals
  static const Color white = Color(0xFFFFFFFF);
  static const Color background = Color(0xFFF5F7FA);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color divider = Color(0xFFE0E0E0);
  static const Color border = Color(0xFFE0E4ED);

  // Text
  static const Color textPrimary = Color(0xFF1A1D23);
  static const Color textSecondary = Color(0xFF6B7280);
  static const Color textHint = Color(0xFF9CA3AF);
  static const Color textOnPrimary = Color(0xFFFFFFFF);

  // Icon
  static const Color iconDefault = Color(0xFF6B7280);
  static const Color iconActive = Color(0xFF1A73E8);

  // Status chips
  static const Color statusPending = Color(0xFFFB8C00);
  static const Color statusConfirmed = Color(0xFF1A73E8);
  static const Color statusCompleted = Color(0xFF2E7D32);
  static const Color statusCancelled = Color(0xFFE53935);

  // Doctor specialties (optional colour coding)
  static const Color cardiology = Color(0xFFE53935);
  static const Color neurology = Color(0xFF7B1FA2);
  static const Color dermatology = Color(0xFF00897B);
  static const Color pediatrics = Color(0xFF1565C0);
  static const Color generalMedicine = Color(0xFF2E7D32);
}
