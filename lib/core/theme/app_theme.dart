import 'package:flutter/material.dart';

abstract final class AppSpacing {
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 24;
  static const double cardRadius = 16;
  static const double pillRadius = 24;
}

@immutable
class AppPalette extends ThemeExtension<AppPalette> {
  const AppPalette({
    required this.primary,
    required this.softTint,
    required this.ink,
    required this.error,
    required this.unreadCardBg,
    required this.unreadCardBorder,
    required this.readCardBg,
    required this.readCardBorder,
    required this.mutedText,
    required this.skeletonBase,
    required this.skeletonHighlight,
    required this.snackbarBg,
    required this.errorTint,
  });

  final Color primary;
  final Color softTint;
  final Color ink;
  final Color error;
  final Color unreadCardBg;
  final Color unreadCardBorder;
  final Color readCardBg;
  final Color readCardBorder;
  final Color mutedText;
  final Color skeletonBase;
  final Color skeletonHighlight;
  final Color snackbarBg;
  final Color errorTint;

  static const light = AppPalette(
    primary: Color(0xFF0891B2),
    softTint: Color(0xFFE6F6FA),
    ink: Color(0xFF0F2530),
    error: Color(0xFFE5484D),
    unreadCardBg: Color(0xFFFFFFFF),
    unreadCardBorder: Color(0xFFD5E6EC),
    readCardBg: Color(0xFFF7FAFC),
    readCardBorder: Color(0xFFE8EFF3),
    mutedText: Color(0xFF647986),
    skeletonBase: Color(0xFFE2ECF1),
    skeletonHighlight: Color(0xFFF1F6F8),
    snackbarBg: Color(0xFF0F2530),
    errorTint: Color(0xFFFDECEC),
  );

  static const dark = AppPalette(
    primary: Color(0xFF22B8D8),
    softTint: Color(0xFF133845),
    ink: Color(0xFFEBF5F8),
    error: Color(0xFFF26B6F),
    unreadCardBg: Color(0xFF142A36),
    unreadCardBorder: Color(0xFF24495B),
    readCardBg: Color(0xFF0F2029),
    readCardBorder: Color(0xFF1A323F),
    mutedText: Color(0xFF93AAB7),
    skeletonBase: Color(0xFF1A3340),
    skeletonHighlight: Color(0xFF234252),
    snackbarBg: Color(0xFF1A3340),
    errorTint: Color(0xFF3A1D22),
  );

  @override
  AppPalette copyWith({Color? primary}) => this;

  @override
  AppPalette lerp(covariant ThemeExtension<AppPalette>? other, double t) {
    if (other is! AppPalette) return this;
    return AppPalette(
      primary: Color.lerp(primary, other.primary, t)!,
      softTint: Color.lerp(softTint, other.softTint, t)!,
      ink: Color.lerp(ink, other.ink, t)!,
      error: Color.lerp(error, other.error, t)!,
      unreadCardBg: Color.lerp(unreadCardBg, other.unreadCardBg, t)!,
      unreadCardBorder: Color.lerp(
        unreadCardBorder,
        other.unreadCardBorder,
        t,
      )!,
      readCardBg: Color.lerp(readCardBg, other.readCardBg, t)!,
      readCardBorder: Color.lerp(readCardBorder, other.readCardBorder, t)!,
      mutedText: Color.lerp(mutedText, other.mutedText, t)!,
      skeletonBase: Color.lerp(skeletonBase, other.skeletonBase, t)!,
      skeletonHighlight: Color.lerp(
        skeletonHighlight,
        other.skeletonHighlight,
        t,
      )!,
      snackbarBg: Color.lerp(snackbarBg, other.snackbarBg, t)!,
      errorTint: Color.lerp(errorTint, other.errorTint, t)!,
    );
  }
}

abstract final class AppTheme {
  static ThemeData light() => _build(Brightness.light);
  static ThemeData dark() => _build(Brightness.dark);

  static ThemeData _build(Brightness brightness) {
    final isLight = brightness == Brightness.light;
    final palette = isLight ? AppPalette.light : AppPalette.dark;

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: ColorScheme(
        brightness: brightness,
        primary: palette.primary,
        onPrimary: Colors.white,
        primaryContainer: palette.softTint,
        onPrimaryContainer: palette.ink,
        secondary: palette.primary,
        onSecondary: Colors.white,
        error: palette.error,
        onError: Colors.white,
        surface: isLight ? const Color(0xFFFDFEFE) : const Color(0xFF0A171F),
        onSurface: palette.ink,
        outline: palette.unreadCardBorder,
      ),
      scaffoldBackgroundColor: isLight
          ? const Color(0xFFFDFEFE)
          : const Color(0xFF0A171F),
      extensions: [palette],
      textTheme: TextTheme(
        headlineMedium: TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.w700,
          color: palette.ink,
          letterSpacing: -0.3,
        ),
        titleMedium: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w700,
          color: palette.ink,
          height: 1.3,
        ),
        bodyMedium: TextStyle(fontSize: 14, color: palette.ink, height: 1.45),
        bodySmall: TextStyle(
          fontSize: 13,
          color: palette.mutedText,
          height: 1.35,
        ),
        labelLarge: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: palette.primary,
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: palette.snackbarBg,
        contentTextStyle: const TextStyle(
          color: Colors.white,
          fontSize: 14,
          fontWeight: FontWeight.w500,
        ),
        actionTextColor: palette.error,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: palette.primary,
          foregroundColor: Colors.white,
          shape: const StadiumBorder(),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        ),
      ),
    );
  }
}

extension AppThemeX on BuildContext {
  AppPalette get palette => Theme.of(this).extension<AppPalette>()!;
}
