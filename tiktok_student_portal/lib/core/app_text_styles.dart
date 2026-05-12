import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

class AppTextStyles {
  static TextStyle heading({Color color = AppColors.textPrimary}) =>
      GoogleFonts.poppins(fontSize: 22, fontWeight: FontWeight.w700, color: color);

  static TextStyle title({Color color = AppColors.textPrimary}) =>
      GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.w600, color: color);

  static TextStyle body({Color color = AppColors.textPrimary}) =>
      GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w400, color: color);

  static TextStyle caption({Color color = AppColors.textTertiary}) =>
      GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w400, color: color);

  static TextStyle label({Color color = AppColors.textSecondary}) =>
      GoogleFonts.poppins(fontSize: 11, fontWeight: FontWeight.w500, color: color);

  static TextStyle semiBold16({Color color = AppColors.textPrimary}) =>
      GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w600, color: color);

  static TextStyle bold28({Color color = AppColors.textPrimary}) =>
      GoogleFonts.poppins(fontSize: 28, fontWeight: FontWeight.w700, color: color);

  static TextStyle bold32({Color color = Colors.white}) =>
      GoogleFonts.poppins(fontSize: 32, fontWeight: FontWeight.w700, color: color);

  static TextStyle bold24({Color color = AppColors.primary}) =>
      GoogleFonts.poppins(fontSize: 24, fontWeight: FontWeight.w700, color: color);

  static TextStyle bold20({Color color = AppColors.textPrimary}) =>
      GoogleFonts.poppins(fontSize: 20, fontWeight: FontWeight.w700, color: color);

  static TextStyle semiBold14({Color color = AppColors.textPrimary}) =>
      GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w600, color: color);

  static TextStyle semiBold12({Color color = AppColors.textSecondary}) =>
      GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w600, color: color);

  static TextStyle bold15({Color color = AppColors.textPrimary}) =>
      GoogleFonts.poppins(fontSize: 15, fontWeight: FontWeight.w700, color: color);
}
