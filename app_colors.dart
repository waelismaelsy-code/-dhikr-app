import 'package:flutter/material.dart';

/// هوية ألوان تطبيق "ذكر"
class AppColors {
  AppColors._();

  // اللون الأساسي: أخضر زمردي
  static const Color emerald = Color(0xFF0C6B4F);
  static const Color emeraldLight = Color(0xFF13875F);
  static const Color emeraldDark = Color(0xFF084A37);
  static const Color emeraldSurface = Color(0xFFE7F5EF);

  // اللون الثانوي: ذهبي
  static const Color gold = Color(0xFFC9A94F);
  static const Color goldLight = Color(0xFFE3CD8C);
  static const Color goldDark = Color(0xFFA3823A);

  // محايدة
  static const Color black = Color(0xFF121212);
  static const Color white = Color(0xFFFFFFFF);
  static const Color offWhite = Color(0xFFF8F9F7);
  static const Color grey = Color(0xFF8A8F8C);
  static const Color greyLight = Color(0xFFE3E6E4);

  // خلفيات الوضع الداكن
  static const Color darkBackground = Color(0xFF0E1512);
  static const Color darkSurface = Color(0xFF16211C);
  static const Color darkSurfaceElevated = Color(0xFF1E2D26);

  // ألوان دلالية
  static const Color success = Color(0xFF2E9E5B);
  static const Color warning = Color(0xFFE0A63A);
  static const Color error = Color(0xFFD1533D);

  // تدرج شاشة البداية والأزرار الكبيرة
  static const LinearGradient emeraldGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [emeraldDark, emerald, emeraldLight],
  );

  static const LinearGradient goldGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [goldDark, gold, goldLight],
  );
}
