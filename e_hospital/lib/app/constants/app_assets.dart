// ignore_for_file: lines_longer_than_80_chars
/// Centralized asset paths for Figma-exported icons, images, and vectors.
class AppAssets {
  const AppAssets._();

  static const String _imagesPath = 'assets/images';
  static const String _iconsPath = 'assets/icons';

  // ── Images ────────────────────────────────────────────────────────────────
  static const String logo = '$_imagesPath/app_logo.png';
  static const String welcomeHero = '$_imagesPath/welcome_hero.png';
  static const String patientAvatarPlaceholder =
      '$_imagesPath/patient_avatar.png';
  static const String doctorAvatarPlaceholder =
      '$_imagesPath/doctor_avatar.png';
  static const String deliveryAvatarPlaceholder =
      '$_imagesPath/delivery_avatar.png';
  static const String ambulanceBanner = '$_imagesPath/ambulance_banner.png';
  static const String emptyStateIllustration = '$_imagesPath/empty_state.png';

  // ── Icons ─────────────────────────────────────────────────────────────────
  static const String icPatient = '$_iconsPath/ic_patient.png';
  static const String icDoctor = '$_iconsPath/ic_doctor.png';
  static const String icDelivery = '$_iconsPath/ic_delivery.png';
  static const String icAmbulance = '$_iconsPath/ic_ambulance.png';
  static const String icPharmacy = '$_iconsPath/ic_pharmacy.png';
  static const String icCalendar = '$_iconsPath/ic_calendar.png';
  static const String icChat = '$_iconsPath/ic_chat.png';
  static const String icVideoCall = '$_iconsPath/ic_video.png';
}

/// Helper aliases for clarity in feature code.
typedef AppImages = AppAssets;
typedef AppIcons = AppAssets;
