import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// ألوان مستوحاة من المخطوطات والأيقونات القبطية:
/// عنابي ليتورجي، ذهب عتيق، ورق البردي، وأزرق نيلي عميق.
class AppColors {
  static const Color oxblood = Color(0xFF6E1423); // العنابي الطقسي
  static const Color oxbloodDark = Color(0xFF52101B);
  static const Color gold = Color(0xFFC9A227); // الذهب العتيق
  static const Color goldSoft = Color(0xFFE3C766);
  static const Color indigo = Color(0xFF213A57); // الأزرق النيلي
  static const Color parchment = Color(0xFFF5ECD8); // ورق البردي
  static const Color parchmentDeep = Color(0xFFEDE0C4);
  static const Color ink = Color(0xFF2B211C); // الحبر
  static const Color inkSoft = Color(0xFF6B5D50);
}

class AppTheme {
  static ThemeData get light {
    final base = ThemeData.light(useMaterial3: true);

    final textTheme = GoogleFonts.notoNaskhArabicTextTheme(base.textTheme)
        .apply(bodyColor: AppColors.ink, displayColor: AppColors.ink);

    return base.copyWith(
      scaffoldBackgroundColor: AppColors.parchment,
      colorScheme: const ColorScheme.light(
        primary: AppColors.oxblood,
        onPrimary: AppColors.parchment,
        secondary: AppColors.gold,
        onSecondary: AppColors.ink,
        surface: AppColors.parchment,
        onSurface: AppColors.ink,
      ),
      textTheme: textTheme,
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.oxblood,
        foregroundColor: AppColors.parchment,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: GoogleFonts.notoNaskhArabic(
          color: AppColors.parchment,
          fontSize: 22,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
