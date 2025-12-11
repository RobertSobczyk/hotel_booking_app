import 'package:flutter/material.dart';

/// App color palette based on Figma design
class AppColors {
  AppColors._();

  // Primary Colors
  static const Color primary = Color(0xFF003580); // Dark blue from AppBar
  static const Color backgroundBrand = Color(0xFF002873); // brand/brandA - Header/Footer

  // Background
  static const Color background = Color(0xFFFFFFFF); // background/backgroundPrimary
  static const Color cardBackground = Color(0xFFFFFFFF);

  // Accent Colors
  static const Color buttonOrange = Color(0xFFFF8F16); // interaction/interactionPrimary from CSS
  static const Color ratingGreen = Color(0xFF85BC39); // content/contentAdditionalD from CSS

  // Text Colors (content colors from Figma CSS)
  static const Color textPrimary = Color(0xFF222222); // content/contentPrimary
  static const Color textSecondary = Color(0xFF595959); // content/contentSecondary
  static const Color textOnPrimary = Color(0xFFFFFFFF); // content/contentInversePrimary
  static const Color textOnButton = Color(0xFFFFFFFF);

  // Icon Colors
  static const Color iconInactive = Color(0xFF595959);
  static const Color iconActive = Color(0xFF003580);

  // UI Elements
  static const Color divider = Color(0xFFE9E9E9); // border/borderSecondary from CSS
  static const Color shadow = Color(0x14000000); // rgba(0, 0, 0, 0.08)
  static const Color shadowDark = Color(0x1A000000); // rgba(0, 0, 0, 0.1)

  // Semantic Colors
  static const Color error = Color(0xFFD32F2F);
  static const Color success = Color(0xFF4CAF50);
  static const Color warning = Color(0xFFFFA726);

  // Aliases for common usage
  static const Color appBarBackground = backgroundBrand;
  static const Color buttonPrimary = buttonOrange;
  static const Color ratingBadge = ratingGreen;
  static const Color backgroundPrimary = background;
}
