import 'package:flutter/material.dart';

/// Spacing, grid, and shape constants
/// 8px base grid (4px for tight gaps)
class AppSpacing {
  AppSpacing._();

  // Base grid
  static const double xs = 4.0;
  static const double sm = 8.0;
  static const double md = 16.0;
  static const double lg = 24.0;
  static const double xl = 32.0;
  static const double xxl = 48.0;

  // Screen padding
  static const double screenHorizontal = 20.0;
  static const double screenVertical = 16.0;

  // Card
  static const double cardRadius = 16.0;
  static const double cardPadding = 16.0;

  // Button
  static const double buttonRadius = 14.0;
  static const double buttonHeight = 52.0;
  static const double buttonHeightSmall = 40.0;

  // Product images
  static const double productAspectRatio = 1.0; // 1:1
  static const double productAspectRatioPortrait = 0.8; // 4:5

  // Bottom nav
  static const double bottomNavHeight = 80.0;

  // App bar
  static const double appBarHeight = 56.0;

  // Border radius
  static const double radiusXs = 4.0;
  static const double radiusSm = 8.0;
  static const double radiusMd = 12.0;
  static const double radiusLg = 16.0;
  static const double radiusXl = 20.0;
  static const double pill = 100.0;
}

/// Shadow tokens - use sparingly, only for elevated elements
class AppShadows {
  AppShadows._();

  static const List<BoxShadow> card = [
    BoxShadow(
      color: Color(0x0A1C1611),
      blurRadius: 12,
      offset: Offset(0, 4),
    ),
  ];

  static const List<BoxShadow> elevated = [
    BoxShadow(
      color: Color(0x141C1611),
      blurRadius: 24,
      offset: Offset(0, 8),
    ),
  ];

  static const List<BoxShadow> stickyCta = [
    BoxShadow(
      color: Color(0x1A1C1611),
      blurRadius: 16,
      offset: Offset(0, -4),
    ),
  ];

  static const List<BoxShadow> buttonPress = [
    BoxShadow(
      color: Color(0x20C6963F),
      blurRadius: 8,
      offset: Offset(0, 2),
    ),
  ];
}

/// Border radius helpers
class AppRadius {
  AppRadius._();

  static const double xs = 4.0;
  static const double sm = 8.0;
  static const double lg = 16.0;
  static const double pill = 100.0;
}
