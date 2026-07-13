import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

/// Typography system - elegant serif for display, clean sans for body
/// Never use more than 2 font families total.
/// Font sizes use flutter_screenutil for responsiveness
class AppTypography {
  AppTypography._();

  // Display/Headline: Elegant serif (Playfair Display)
  static TextStyle get displayLarge => GoogleFonts.playfairDisplay(
        fontSize: 40.sp,
        fontWeight: FontWeight.w400,
        letterSpacing: 0.5,
        color: const Color(0xFF1C1611),
      );

  static TextStyle get displayMedium => GoogleFonts.playfairDisplay(
        fontSize: 36.sp,
        fontWeight: FontWeight.w400,
        letterSpacing: 0.3,
        color: const Color(0xFF1C1611),
      );

  static TextStyle get h1 => GoogleFonts.playfairDisplay(
        fontSize: 28.sp,
        fontWeight: FontWeight.w500,
        color: const Color(0xFF1C1611),
      );

  static TextStyle get h2 => GoogleFonts.playfairDisplay(
        fontSize: 22.sp,
        fontWeight: FontWeight.w500,
        color: const Color(0xFF1C1611),
      );

  static TextStyle get h3 => GoogleFonts.workSans(
        fontSize: 20.sp,
        fontWeight: FontWeight.w500,
        color: const Color(0xFF1C1611),
      );

  // Body/UI: Clean humanist sans (Work Sans)
  static TextStyle get bodyLarge => GoogleFonts.workSans(
        fontSize: 16.sp,
        fontWeight: FontWeight.w400,
        color: const Color(0xFF1C1611),
      );

  static TextStyle get bodyMedium => GoogleFonts.workSans(
        fontSize: 14.sp,
        fontWeight: FontWeight.w400,
        color: const Color(0xFF1C1611),
      );

  static TextStyle get bodySmall => GoogleFonts.workSans(
        fontSize: 13.sp,
        fontWeight: FontWeight.w400,
        color: const Color(0xFF6B5E4F),
      );

  // Caption
  static TextStyle get caption => GoogleFonts.workSans(
        fontSize: 12.sp,
        fontWeight: FontWeight.w400,
        color: const Color(0xFF6B5E4F),
      );

  // Price text
  static TextStyle get priceLarge => GoogleFonts.workSans(
        fontSize: 24.sp,
        fontWeight: FontWeight.w600,
        color: const Color(0xFF1C1611),
      );

  static TextStyle get priceMedium => GoogleFonts.workSans(
        fontSize: 18.sp,
        fontWeight: FontWeight.w600,
        color: const Color(0xFF1C1611),
      );

  static TextStyle get priceSmall => GoogleFonts.workSans(
        fontSize: 14.sp,
        fontWeight: FontWeight.w600,
        color: const Color(0xFF1C1611),
      );

  // Button text
  static TextStyle get buttonLarge => GoogleFonts.workSans(
        fontSize: 16.sp,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.5,
      );

  static TextStyle get buttonMedium => GoogleFonts.workSans(
        fontSize: 14.sp,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.3,
      );

  // Label
  static TextStyle get labelMedium => GoogleFonts.workSans(
        fontSize: 12.sp,
        fontWeight: FontWeight.w500,
        letterSpacing: 0.5,
      );

  // On dark backgrounds (Premium tier)
  static TextStyle get onDark => GoogleFonts.playfairDisplay(
        fontSize: 24.sp,
        fontWeight: FontWeight.w400,
        color: const Color(0xFFFFFBF5),
      );

  static TextStyle get onDarkBody => GoogleFonts.workSans(
        fontSize: 14.sp,
        fontWeight: FontWeight.w400,
        color: const Color(0xFFE0D8CC),
      );
}
