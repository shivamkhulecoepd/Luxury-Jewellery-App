import 'package:flutter/material.dart';

/// App color tokens - NEVER hardcode hex in widgets, always use theme tokens.
/// Three-word guide: Refined, Warm, Confident.
class AppColors {
  AppColors._();

  // ==================== LIGHT THEME COLORS ====================
  
  // Background colors - Light
  static const Color lightBackground = Color(0xFFFFFBF5); // warm ivory
  static const Color lightSurface = Color(0xFFFFFFFF); // cards
  static const Color lightSurfaceVariant = Color(0xFFF5F0E8); // secondary surfaces
  
  // Text colors - Light
  static const Color lightTextPrimary = Color(0xFF1C1611);
  static const Color lightTextSecondary = Color(0xFF6B5E4F);
  static const Color lightTextTertiary = Color(0xFF9A8D7F);
  static const Color lightTextOnDark = Color(0xFFFFFBF5);
  
  // Border/Divider - Light
  static const Color lightDivider = Color(0xFFE9E1D3);
  static const Color lightBorder = Color(0xFFE0D8CC);
  
  // ==================== DARK THEME COLORS ====================
  
  // Background colors - Dark
  static const Color darkBackground = Color(0xFF121110); // deep warm black
  static const Color darkSurface = Color(0xFF1C1A18); // cards
  static const Color darkSurfaceVariant = Color(0xFF252220); // elevated surfaces
  
  // Text colors - Dark
  static const Color darkTextPrimary = Color(0xFFF5F0E8); // warm off-white
  static const Color darkTextSecondary = Color(0xFFB5A99A); // muted warm
  static const Color darkTextTertiary = Color(0xFF7A6E62);
  static const Color darkTextOnLight = Color(0xFF1C1611);
  
  // Border/Divider - Dark
  static const Color darkDivider = Color(0xFF2E2A26);
  static const Color darkBorder = Color(0xFF3A352F);
  
  // ==================== BACKWARD COMPATIBLE ALIASES (Light theme defaults) ====================
  // These are kept for backward compatibility. In themes, use Theme.of(context).colorScheme
  
  static const Color backgroundPrimary = lightBackground;
  static const Color backgroundSurface = lightSurface;
  static const Color textPrimary = lightTextPrimary;
  static const Color textSecondary = lightTextSecondary;
  static const Color divider = lightDivider;
  
  // ==================== SHARED SEMANTIC COLORS ====================
  
  // Primary gold accent (shared)
  static const Color goldStart = Color(0xFFC6963F);
  static const Color goldEnd = Color(0xFFE7C77C);
  static const Color deepGold = Color(0xFF8A6A2F);
  static const Color roseAccent = Color(0xFFB98A7A);
  
  // Status colors (shared - work on both themes)
  static const Color success = Color(0xFF3F7A5A);
  static const Color successLight = Color(0xFFE8F5EE);
  static const Color successDark = Color(0xFF2D5E44);
  
  static const Color error = Color(0xFFA94438);
  static const Color errorLight = Color(0xFFFCEAEA);
  static const Color errorDark = Color(0xFF8B352C);
  
  static const Color warning = Color(0xFFB8860B);
  static const Color warningLight = Color(0xFFFFF8E7);
  static const Color warningDark = Color(0xFF8B6914);
  
  static const Color info = Color(0xFF4A7FA7);
  static const Color infoLight = Color(0xFFE7F2FA);
  static const Color infoDark = Color(0xFF3A6587);
  
  // ==================== TIER-SPECIFIC COLORS ====================
  
  // Premium: deep charcoal + gold foil
  static const Color premiumBackground = Color(0xFF0E0D0C);
  static const Color premiumGold = Color(0xFFD4AF6A);
  static const Color premiumText = Color(0xFFFFFBF5);
  static const Color premiumSurface = Color(0xFF1A1815);
  
  // Signature: ivory + warm gold
  static const Color signatureBackground = Color(0xFFFFFBF5);
  static const Color signatureGold = Color(0xFFC6963F);
  
  // Essentials: soft blush/silver
  static const Color essentialsBackground = Color(0xFFF7F2EC);
  static const Color essentialsSilver = Color(0xFF9B9B93);
  
  // ==================== GRADIENT HELPERS ====================
  
  static const LinearGradient goldGradient = LinearGradient(
    colors: [goldStart, goldEnd],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  static const LinearGradient premiumGradient = LinearGradient(
    colors: [Color(0xFF1A1815), Color(0xFF0E0D0C)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );
  
  static const LinearGradient shimmerGradient = LinearGradient(
    colors: [
      Color(0x1A6B5E4F),
      Color(0x336B5E4F),
      Color(0x1A6B5E4F),
    ],
    stops: [0.0, 0.5, 1.0],
    begin: Alignment(-1.0, -0.3),
    end: Alignment(1.0, 0.3),
  );
  
  static const LinearGradient darkShimmerGradient = LinearGradient(
    colors: [
      Color(0x1AB5A99A),
      Color(0x33B5A99A),
      Color(0x1AB5A99A),
    ],
    stops: [0.0, 0.5, 1.0],
    begin: Alignment(-1.0, -0.3),
    end: Alignment(1.0, 0.3),
  );
  
  // ==================== THEME-AWARE COLOR GETTERS ====================
  // Use these in widgets that need to adapt to theme
  
  static Color background(BuildContext context) => 
    Theme.of(context).brightness == Brightness.dark ? darkBackground : lightBackground;
  
  static Color surface(BuildContext context) => 
    Theme.of(context).brightness == Brightness.dark ? darkSurface : lightSurface;
  
  static Color surfaceVariant(BuildContext context) => 
    Theme.of(context).brightness == Brightness.dark ? darkSurfaceVariant : lightSurfaceVariant;
  
  static Color text(BuildContext context) => 
    Theme.of(context).brightness == Brightness.dark ? darkTextPrimary : lightTextPrimary;
  
  static Color textSecondaryColor(BuildContext context) => 
    Theme.of(context).brightness == Brightness.dark ? darkTextSecondary : lightTextSecondary;
  
  static Color dividerColor(BuildContext context) => 
    Theme.of(context).brightness == Brightness.dark ? darkDivider : lightDivider;
}

/// Extension to easily access theme-aware colors
extension AppColorsExtension on BuildContext {
  bool get isDarkMode => Theme.of(this).brightness == Brightness.dark;
  
  Color get backgroundColor => 
    isDarkMode ? AppColors.darkBackground : AppColors.lightBackground;
  
  Color get surfaceColor => 
    isDarkMode ? AppColors.darkSurface : AppColors.lightSurface;
  
  Color get surfaceVariantColor => 
    isDarkMode ? AppColors.darkSurfaceVariant : AppColors.lightSurfaceVariant;
  
  Color get textColor => 
    isDarkMode ? AppColors.darkTextPrimary : AppColors.lightTextPrimary;
  
  Color get textSecondaryColor => 
    isDarkMode ? AppColors.darkTextSecondary : AppColors.lightTextSecondary;
  
  Color get textTertiaryColor => 
    isDarkMode ? AppColors.darkTextTertiary : AppColors.lightTextTertiary;
  
  Color get dividerColor => 
    isDarkMode ? AppColors.darkDivider : AppColors.lightDivider;
  
  Color get borderColor => 
    isDarkMode ? AppColors.darkBorder : AppColors.lightBorder;
  
  Color get successColor => 
    isDarkMode ? AppColors.successDark : AppColors.success;
  
  Color get errorColor => 
    isDarkMode ? AppColors.errorDark : AppColors.error;
  
  Color get warningColor => 
    isDarkMode ? AppColors.warningDark : AppColors.warning;
  
  Color get infoColor => 
    isDarkMode ? AppColors.infoDark : AppColors.info;
}
