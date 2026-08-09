import 'package:flutter/material.dart';

class AppConstants {
  AppConstants._();

  // App Info
  static const String appName = 'Gold Deposit Calculator';
  static const String appVersion = '1.0.0';
  static const String appTagline = 'Timeless Beauty. Everlasting Value.';
  static const String brandName = 'Ponkudam Gold & Diamond';

  // Colors
  static const Color primaryGold = Color(0xFFD4AF37);
  static const Color secondaryDark = Color(0xFF1F1F1F);
  static const Color backgroundLight = Color(0xFFFAFAFA);
  static const Color darkGreen = Color(0xFF0D3B2E);
  static const Color cardWhite = Color(0xFFFFFFFF);
  static const Color errorRed = Color(0xFFD32F2F);
  static const Color successGreen = Color(0xFF388E3C);
  static const Color goldLight = Color(0xFFF5E6A3);
  static const Color goldDark = Color(0xFFB8941F);
  static const Color textPrimary = Color(0xFF1F1F1F);
  static const Color textSecondary = Color(0xFF757575);
  static const Color textOnDark = Color(0xFFFAFAFA);

  // SharedPreferences Keys
  static const String keyIsLoggedIn = 'is_logged_in';
  static const String keyUsername = 'username';
  static const String keyUserRole = 'user_role';
  static const String keyDisplayName = 'display_name';

  // Durations
  static const Duration splashDuration = Duration(seconds: 2);
  static const Duration animationDuration = Duration(milliseconds: 300);
  static const Duration snackBarDuration = Duration(seconds: 3);

  // Sizes
  static const double borderRadiusSmall = 8.0;
  static const double borderRadiusMedium = 12.0;
  static const double borderRadiusLarge = 16.0;
  static const double borderRadiusXLarge = 24.0;
  static const double cardElevation = 2.0;
  static const double logoSize = 120.0;
  static const double splashLogoSize = 150.0;

  // Padding
  static const double paddingSmall = 8.0;
  static const double paddingMedium = 16.0;
  static const double paddingLarge = 24.0;
  static const double paddingXLarge = 32.0;
}
