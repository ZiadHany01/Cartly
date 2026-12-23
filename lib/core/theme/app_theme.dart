import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';

abstract final class AppColors {
  static const Color background = Color(0xFF0F1115);
  static const Color surface = Color(0xFF181C23);
  static const Color surfaceBorder = Color(0xFF2A3039);
  static const Color textPrimary = Color(0xFFF8FAFC);
  static const Color textMuted = Color(0xFF9BA4B1);
  static const Color accent = Color(0xFFFACC15);
  static const Color buttonText = Color(0xFF111827);
  static const Color divider = Color(0xFF252A32);
  static const Color error = Color(0xFFEF4444);
  static const Color success = Color(0xFF22C55E);
  static const Color lightBackground = Color(0xFFFFFFFF);
  static const Color splashSubtitleDark = Color(0xFF94A3B8);
  static const Color splashSubtitleLight = Color(0xFF64748B);
}

abstract final class AppTextStyles {
  static TextStyle get eyebrow => GoogleFonts.inter(
    color: AppColors.accent,
    fontSize: 11,
    fontWeight: FontWeight.w700,
    letterSpacing: 1.35,
  );

  static TextStyle get headingLarge => GoogleFonts.outfit(
    color: AppColors.textPrimary,
    fontSize: 30,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.3,
  );

  static TextStyle get headingMedium => GoogleFonts.outfit(
    color: AppColors.textPrimary,
    fontSize: 22,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.2,
  );

  static TextStyle get subtitle =>
      GoogleFonts.inter(color: AppColors.textMuted, fontSize: 14, height: 1.45);

  static TextStyle get bodyMedium =>
      GoogleFonts.inter(color: AppColors.textPrimary, fontSize: 15);

  static TextStyle get bodyMuted =>
      GoogleFonts.inter(color: AppColors.textMuted, fontSize: 14, height: 1.45);

  static TextStyle get bodyMutedStrong => GoogleFonts.inter(
    color: AppColors.textPrimary,
    fontSize: 14,
    fontWeight: FontWeight.w600,
    height: 1.45,
  );

  static TextStyle get bodySmallMuted =>
      GoogleFonts.inter(color: AppColors.textMuted, fontSize: 13, height: 1.55);

  static TextStyle get fieldLabel => GoogleFonts.inter(
    color: AppColors.textPrimary,
    fontSize: 15,
    fontWeight: FontWeight.w700,
  );

  static TextStyle get fieldHint =>
      GoogleFonts.inter(color: AppColors.textMuted, fontSize: 15);

  static TextStyle get fieldError => GoogleFonts.inter(
    color: AppColors.error,
    fontSize: 12,
    fontWeight: FontWeight.w500,
  );

  static TextStyle get primaryButton => GoogleFonts.inter(
    color: AppColors.buttonText,
    fontSize: 15,
    fontWeight: FontWeight.w800,
  );

  static TextStyle get secondaryButton => GoogleFonts.inter(
    color: AppColors.textPrimary,
    fontSize: 13,
    fontWeight: FontWeight.w600,
  );

  static TextStyle get accentAction => GoogleFonts.inter(
    color: AppColors.accent,
    fontSize: 14,
    fontWeight: FontWeight.w600,
  );

  static TextStyle get accentLink => GoogleFonts.inter(
    color: AppColors.accent,
    fontSize: 14,
    fontWeight: FontWeight.w700,
  );

  static TextStyle get accentLinkUnderlined => GoogleFonts.inter(
    color: AppColors.accent,
    fontSize: 14,
    fontWeight: FontWeight.w700,
    decoration: TextDecoration.underline,
    decorationColor: AppColors.accent,
  );

  static TextStyle get badgeLabel => GoogleFonts.inter(
    color: AppColors.textMuted,
    fontSize: 13,
    fontWeight: FontWeight.w600,
  );
}

abstract final class AppTheme {
  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: AppColors.background,
      colorScheme: const ColorScheme.dark(
        primary: AppColors.accent,
        onPrimary: AppColors.buttonText,
        surface: AppColors.surface,
        onSurface: AppColors.textPrimary,
        error: AppColors.error,
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: AppColors.surface,
        contentTextStyle: AppTextStyles.bodyMedium,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
          side: const BorderSide(color: AppColors.surfaceBorder),
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: AppColors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: const BorderSide(color: AppColors.surfaceBorder),
        ),
      ),
    );
  }
}
