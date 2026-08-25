import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

abstract class AppTextStyles {
  // Bold Headings
  static TextStyle heading24Bold({Color color = AppColors.lightPrimary}) =>
      GoogleFonts.poppins(
        fontSize: 24,
        fontWeight: FontWeight.w700,
        color: color,
      );

  static TextStyle heading20Bold({Color color = AppColors.lightPrimary}) =>
      GoogleFonts.poppins(
        fontSize: 20,
        fontWeight: FontWeight.w700,
        color: color,
      );

  // Subtitles / Body
  static TextStyle body16Medium({Color color = AppColors.lightMainText}) =>
      GoogleFonts.poppins(
        fontSize: 16,
        fontWeight: FontWeight.w500,
        color: color,
      );

  static TextStyle body14Regular({Color color = AppColors.lightSecText}) =>
      GoogleFonts.poppins(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        height: 1.5,
        color: color,
      );

  static TextStyle body16SemiBold({Color color = AppColors.lightPrimary}) =>
      GoogleFonts.poppins(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        color: color,
      );

  // Button text
  static TextStyle button16Medium({Color color = AppColors.white}) =>
      GoogleFonts.poppins(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        color: color,
      );

  // Labels
  static TextStyle label14Medium({Color color = AppColors.lightPrimary}) =>
      GoogleFonts.poppins(
        fontSize: 14,
        fontWeight: FontWeight.w500,
        color: color,
      );
}
