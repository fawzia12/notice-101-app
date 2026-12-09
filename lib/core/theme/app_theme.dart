import 'package:flutter/material.dart';

/// Theme palette tokens from the Notice 101 brief:
/// `#0891B2`, `#E6F6FA`, `#0F2530`, `#E5484D`.
@immutable
class AppColorsExtension extends ThemeExtension<AppColorsExtension> {
  const AppColorsExtension({
    required this.primaryTeal,
    required this.softTint,
    required this.inkDark,
    required this.errorRed,
    required this.unreadCardBackground,
    required this.unreadCardBorder,
    required this.readCardBackground,
    required this.readCardBorder,
    required this.mutedText,
    required this.skeletonBase,
    required this.skeletonHighlight,
    required this.snackbarBackground,
    required this.errorTint,
  });

  final Color primaryTeal;
  final Color softTint;
  final Color inkDark;
  final Color errorRed;
  final Color unreadCardBackground;
  final Color unreadCardBorder;
  final Color readCardBackground;
  final Color readCardBorder;
  final Color mutedText;
  final Color skeletonBase;
  final Color skeletonHighlight;
  final Color snackbarBackground;
  final Color errorTint;

  static const light = AppColorsExtension(
    primaryTeal: Color(0xFF0891B2),
    softTint: Color(0xFFE6F6FA),
    inkDark: Color(0xFF0F2530),
    errorRed: Color(0xFFE5484D),
    unreadCardBackground: Color(0xFFFFFFFF),
    unreadCardBorder: Color(0xFFD5E6EC),
    readCardBackground: Color(0xFFF7FAFC),
    readCardBorder: Color(0xFFE8EFF3),
    mutedText: Color(0xFF647986),
    skeletonBase: Color(0xFFE2ECF1),
    skeletonHighlight: Color(0xFFF1F6F8),
    snackbarBackground: Color(0xFF0F2530),
    errorTint: Color(0xFFFDECEC),
  );

  static const dark = AppColorsExtension(
    primaryTeal: Color(0xFF22B8D8),
    softTint: Color(0xFF133845),
    inkDark: Color(0xFFEBF5F8),
    errorRed: Color(0xFFF26B6F),
    unreadCardBackground: Color(0xFF142A36),
    unreadCardBorder: Color(0xFF24495B),
    readCardBackground: Color(0xFF0F2029),
    readCardBorder: Color(0xFF1A323F),
    mutedText: Color(0xFF93AAB7),
    skeletonBase: Color(0xFF1A3340),
    skeletonHighlight: Color(0xFF234252),
    snackbarBackground: Color(0xFF1A3340),
    errorTint: Color(0xFF3A1D22),
  );

  @override
  AppColorsExtension copyWith({
    Color? primaryTeal,
    Color? softTint,
    Color? inkDark,
    Color? errorRed,
    Color? unreadCardBackground,
    Color? unreadCardBorder,
    Color? readCardBackground,
    Color? readCardBorder,
    Color? mutedText,
    Color? skeletonBase,
    Color? skeletonHighlight,
    Color? snackbarBackground,
    Color? errorTint,
  }) {
    return AppColorsExtension(
      primaryTeal: primaryTeal ?? this.primaryTeal,
      softTint: softTint ?? this.softTint,
      inkDark: inkDark ?? this.inkDark,
      errorRed: errorRed ?? this.errorRed,
      unreadCardBackground: unreadCardBackground ?? this.unreadCardBackground,
      unreadCardBorder: unreadCardBorder ?? this.unreadCardBorder,
      readCardBackground: readCardBackground ?? this.readCardBackground,
      readCardBorder: readCardBorder ?? this.readCardBorder,
      mutedText: mutedText ?? this.mutedText,
      skeletonBase: skeletonBase ?? this.skeletonBase,
      skeletonHighlight: skeletonHighlight ?? this.skeletonHighlight,
      snackbarBackground: snackbarBackground ?? this.snackbarBackground,
      errorTint: errorTint ?? this.errorTint,
    );
  }

  @override
  AppColorsExtension lerp(
    covariant ThemeExtension<AppColorsExtension>? other,
    double t,
  ) {
    if (other is! AppColorsExtension) return this;
    return AppColorsExtension(
      primaryTeal: Color.lerp(primaryTeal, other.primaryTeal, t)!,
      softTint: Color.lerp(softTint, other.softTint, t)!,
      inkDark: Color.lerp(inkDark, other.inkDark, t)!,
      errorRed: Color.lerp(errorRed, other.errorRed, t)!,
      unreadCardBackground: Color.lerp(
        unreadCardBackground,
        other.unreadCardBackground,
        t,
      )!,
      unreadCardBorder: Color.lerp(
        unreadCardBorder,
        other.unreadCardBorder,
        t,
      )!,
      readCardBackground: Color.lerp(
        readCardBackground,
        other.readCardBackground,
        t,
      )!,
      readCardBorder: Color.lerp(readCardBorder, other.readCardBorder, t)!,
      mutedText: Color.lerp(mutedText, other.mutedText, t)!,
      skeletonBase: Color.lerp(skeletonBase, other.skeletonBase, t)!,
      skeletonHighlight: Color.lerp(
        skeletonHighlight,
        other.skeletonHighlight,
        t,
      )!,
      snackbarBackground: Color.lerp(
        snackbarBackground,
        other.snackbarBackground,
        t,
      )!,
      errorTint: Color.lerp(errorTint, other.errorTint, t)!,
    );
  }
}

/// Consistent spacing tokens sourced from theme rather than magic literals.
@immutable
class AppSpacingExtension extends ThemeExtension<AppSpacingExtension> {
  const AppSpacingExtension({
    this.xs = 4,
    this.sm = 8,
    this.md = 12,
    this.lg = 16,
    this.xl = 24,
    this.cardRadius = 16,
    this.pillRadius = 24,
  });

  final double xs;
  final double sm;
  final double md;
  final double lg;
  final double xl;
  final double cardRadius;
  final double pillRadius;

  static const standard = AppSpacingExtension();

  @override
  AppSpacingExtension copyWith({
    double? xs,
    double? sm,
    double? md,
    double? lg,
    double? xl,
    double? cardRadius,
    double? pillRadius,
  }) {
    return AppSpacingExtension(
      xs: xs ?? this.xs,
      sm: sm ?? this.sm,
      md: md ?? this.md,
      lg: lg ?? this.lg,
      xl: xl ?? this.xl,
      cardRadius: cardRadius ?? this.cardRadius,
      pillRadius: pillRadius ?? this.pillRadius,
    );
  }

  @override
  AppSpacingExtension lerp(
    covariant ThemeExtension<AppSpacingExtension>? other,
    double t,
  ) {
    if (other is! AppSpacingExtension) return this;
    return this;
  }
}

abstract final class AppTheme {
  static ThemeData light() => _buildTheme(Brightness.light);

  static ThemeData dark() => _buildTheme(Brightness.dark);

  static ThemeData _buildTheme(Brightness brightness) {
    final isLight = brightness == Brightness.light;
    final palette = isLight
        ? AppColorsExtension.light
        : AppColorsExtension.dark;
    final colorScheme = ColorScheme(
      brightness: brightness,
      primary: palette.primaryTeal,
      onPrimary: Colors.white,
      primaryContainer: palette.softTint,
      onPrimaryContainer: palette.inkDark,
      secondary: palette.primaryTeal,
      onSecondary: Colors.white,
      error: palette.errorRed,
      onError: Colors.white,
      surface: isLight ? const Color(0xFFFDFEFE) : const Color(0xFF0A171F),
      onSurface: palette.inkDark,
      outline: palette.unreadCardBorder,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: colorScheme.surface,
      extensions: [palette, AppSpacingExtension.standard],
      textTheme: TextTheme(
        headlineMedium: TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.w700,
          color: palette.inkDark,
          letterSpacing: -0.3,
        ),
        titleMedium: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w700,
          color: palette.inkDark,
          height: 1.3,
        ),
        bodyMedium: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w400,
          color: palette.inkDark,
          height: 1.45,
        ),
        bodySmall: TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w400,
          color: palette.mutedText,
          height: 1.35,
        ),
        labelLarge: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: palette.primaryTeal,
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: palette.snackbarBackground,
        contentTextStyle: const TextStyle(
          color: Colors.white,
          fontSize: 14,
          fontWeight: FontWeight.w500,
        ),
        actionTextColor: palette.errorRed,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: palette.primaryTeal,
          foregroundColor: Colors.white,
          shape: const StadiumBorder(),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        ),
      ),
    );
  }
}

extension AppThemeContextX on BuildContext {
  AppColorsExtension get appColors =>
      Theme.of(this).extension<AppColorsExtension>()!;

  AppSpacingExtension get appSpacing =>
      Theme.of(this).extension<AppSpacingExtension>()!;
}
