/// App dimensions based on Figma design (375px width reference)
class AppDimens {
  AppDimens._();

  // Design reference
  static const double designWidth = 375.0;

  // App structure (from Figma CSS)
  static const double notificationBarHeight = 24.0; // app/sm/notificationbar
  static const double appBarHeight = 56.0; // app/sm/header (changed height from 48 to 56)
  static const double bottomNavHeight = 80.0; // app/sm/bottombar M3 Bottombar

  // Spacing (from Figma CSS)
  static const double spacing2 = 2.0;
  static const double spacing4 = 4.0;
  static const double spacing6 = 6.0;
  static const double spacing8 = 8.0;
  static const double spacing12 = 12.0;
  static const double spacing16 = 16.0;
  static const double spacing20 = 20.0;
  static const double spacing24 = 24.0;
  static const double spacing32 = 32.0;

  // Hotel Card (from Figma CSS - hotelbox1)
  static const double hotelCardWidth = 343.0; // Exact width from CSS
  static const double hotelCardHeight = 355.0; // Total height including 16px bottom padding
  static const double hotelCardRadius = 5.0; // border-radius from CSS
  static const double hotelImageHeight = 186.0; // hotelImage/Slider//sm height from CSS
  static const double hotelCardPadding = 16.0; // padding: 0px 16px
  static const double hotelCardGap = 16.0; // gap: 16px

  // Rating Badge (from Figma CSS - ratingBadge)
  static const double ratingBadgeHeight = 24.0;
  static const double ratingBadgeWidth = 70.0;
  static const double ratingBadgePadding = 4.0;
  static const double ratingBadgeRadius = 2.0;
  static const double ratingBadgeGap = 2.0;

  // Border Radius
  static const double radiusSmall = 4.0;
  static const double radiusMedium = 8.0;
  static const double radiusLarge = 12.0;
  static const double radiusCard = 5.0;

  // Button (from Figma CSS - .button/baseTextOnly)
  static const double buttonHeight = 40.0; // height: 40px from CSS
  static const double buttonRadius = 4.0; // border-radius: 4px from CSS
  static const double buttonPaddingVertical = 10.0; // padding: 10px 16px
  static const double buttonPaddingHorizontal = 16.0;

  // Bottom Navigation (from Figma CSS - navigation-bar segment)
  static const double bottomNavSegmentWidth = 103.0; // First segment width
  static const double bottomNavIconSize = 64.0; // icon container
  static const double bottomNavIconHeight = 32.0;
  static const double bottomNavActiveIndicatorRadius = 20.0;

  // Icon Sizes
  static const double iconSmall = 16.0;
  static const double iconMedium = 24.0;
  static const double iconLarge = 32.0;

  // Favorite Icon
  static const double favoriteIconSize = 32.0;
  static const double favoriteIconPadding = 8.0;

  // Header Icons
  static const double headerIconButtonSize = 40.0; // iconButton/headerBack from CSS
}
