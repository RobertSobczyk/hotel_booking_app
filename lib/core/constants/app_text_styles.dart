import 'package:flutter/material.dart';
import 'app_colors.dart';

/// App text styles based on Figma design
class AppTextStyles {
  AppTextStyles._();

  // Font family (from Figma CSS)
  static const String fontFamily = 'Open Sans';

  // AppBar Title (headline/sm/headlineSmall from Figma CSS)
  static const TextStyle appBarTitle = TextStyle(
    fontFamily: fontFamily,
    fontSize: 16, // from CSS: font-size: 16px
    fontWeight: FontWeight.w700, // from CSS: font-weight: 700
    height: 1.375, // from CSS: line-height: 22px (22/16 = 1.375)
    color: AppColors.textOnPrimary,
  );

  // Section Headline (headline/sm/headlineMedium from Figma CSS)
  static const TextStyle subtitle = TextStyle(
    fontFamily: fontFamily,
    fontSize: 18, // from CSS: font-size: 18px
    fontWeight: FontWeight.w700, // from CSS: font-weight: 700
    height: 1.222, // from CSS: line-height: 22px (22/18 = 1.222)
    color: AppColors.textPrimary,
  );

  // Hotel Name (labels/labelMediumBold from Figma CSS)
  static const TextStyle hotelName = TextStyle(
    fontFamily: fontFamily,
    fontSize: 16, // from CSS: font-size: 16px
    fontWeight: FontWeight.w700, // from CSS: font-weight: 700
    height: 1.375, // from CSS: line-height: 22px (22/16 = 1.375)
    color: AppColors.textPrimary,
  );

  // Hotel Location (labels/labelSmall from Figma CSS)
  static const TextStyle hotelLocation = TextStyle(
    fontFamily: fontFamily,
    fontSize: 14, // from CSS: font-size: 14px
    fontWeight: FontWeight.w400, // from CSS: font-weight: 400
    height: 1.428, // from CSS: line-height: 20px (20/14 = 1.428)
    color: AppColors.textSecondary,
  );

  // Rating Badge Text (labels/labelXSmallBold from Figma CSS)
  static const TextStyle rating = TextStyle(
    fontFamily: fontFamily,
    fontSize: 12, // from CSS: font-size: 12px
    fontWeight: FontWeight.w700, // from CSS: font-weight: 700
    height: 1.333, // from CSS: line-height: 16px (16/12 = 1.333)
    color: AppColors.textOnPrimary,
  );

  // Rating Description (labels/labelXSmallBold from Figma CSS)
  static const TextStyle ratingDescription = TextStyle(
    fontFamily: fontFamily,
    fontSize: 12,
    fontWeight: FontWeight.w700,
    height: 1.333,
    color: AppColors.textOnPrimary,
  );

  // Button Text (labels/labelSmallBold from Figma CSS)
  static const TextStyle button = TextStyle(
    fontFamily: fontFamily,
    fontSize: 14, // from CSS: font-size: 14px
    fontWeight: FontWeight.w700, // from CSS: font-weight: 700
    height: 1.428, // from CSS: line-height: 20px (20/14 = 1.428)
    color: AppColors.textOnButton,
  );

  // Bottom Nav Label
  static const TextStyle bottomNavLabel = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w500,
    height: 1.2,
  );

  // Body Text
  static const TextStyle bodyMedium = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: AppColors.textPrimary,
    height: 1.4,
  );

  // Caption
  static const TextStyle caption = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: AppColors.textSecondary,
    height: 1.3,
  );
}
