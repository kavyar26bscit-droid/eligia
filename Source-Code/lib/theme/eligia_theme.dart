import 'package:flutter/material.dart';

import 'eligia_colors.dart';

/// Material 3 light and dark theme definitions for Eligia.
class EligiaTheme {
  EligiaTheme._();

  static ThemeData get light => _buildTheme(Brightness.light);

  static ThemeData get dark => _buildTheme(Brightness.dark);

  static ThemeData _buildTheme(Brightness brightness) {
    final isDark = brightness == Brightness.dark;

    final primary = isDark ? EligiaColors.primaryDark : EligiaColors.primaryLight;
    final secondary = isDark ? EligiaColors.emeraldDark : EligiaColors.emeraldLight;
    final tertiary = isDark ? EligiaColors.amberDark : EligiaColors.amberLight;
    final background = isDark ? EligiaColors.backgroundDark : EligiaColors.backgroundLight;
    final surface = isDark ? EligiaColors.surfaceDark : EligiaColors.surfaceLight;
    final surfaceAlt = isDark ? EligiaColors.surfaceAltDark : EligiaColors.surfaceAltLight;
    final border = isDark ? EligiaColors.borderDark : EligiaColors.borderLight;

    final colorScheme = ColorScheme(
      brightness: brightness,
      primary: primary,
      onPrimary: isDark ? const Color(0xFF0B1033) : Colors.white,
      primaryContainer: isDark
          ? EligiaColors.primaryContainerDark
          : EligiaColors.primaryContainerLight,
      onPrimaryContainer: isDark ? const Color(0xFFDDE1FF) : const Color(0xFF1A227A),
      secondary: secondary,
      onSecondary: isDark ? const Color(0xFF05291C) : Colors.white,
      secondaryContainer: isDark
          ? EligiaColors.emeraldContainerDark
          : EligiaColors.emeraldContainerLight,
      onSecondaryContainer: isDark ? const Color(0xFFA7F3D0) : const Color(0xFF064E3B),
      tertiary: tertiary,
      onTertiary: isDark ? const Color(0xFF332000) : Colors.white,
      tertiaryContainer: isDark
          ? EligiaColors.amberContainerDark
          : EligiaColors.amberContainerLight,
      onTertiaryContainer: isDark ? const Color(0xFFFDE68A) : const Color(0xFF78350F),
      error: isDark ? const Color(0xFFF87171) : const Color(0xFFDC2626),
      onError: isDark ? const Color(0xFF3D0606) : Colors.white,
      surface: surface,
      onSurface: isDark ? const Color(0xFFF1F5F9) : const Color(0xFF111827),
      onSurfaceVariant: isDark ? const Color(0xFF94A3B8) : const Color(0xFF5B6476),
      outline: border,
      outlineVariant: border.withValues(alpha: 0.7),
      surfaceContainerHighest: surfaceAlt,
    );

    final baseText = (isDark ? Typography.material2021().white : Typography.material2021().black);
    final textTheme = baseText.copyWith(
      displaySmall: baseText.displaySmall?.copyWith(
        fontWeight: FontWeight.w800,
        letterSpacing: -0.8,
      ),
      headlineMedium: baseText.headlineMedium?.copyWith(
        fontWeight: FontWeight.w800,
        letterSpacing: -0.6,
      ),
      headlineSmall: baseText.headlineSmall?.copyWith(
        fontWeight: FontWeight.w700,
        letterSpacing: -0.4,
      ),
      titleLarge: baseText.titleLarge?.copyWith(
        fontWeight: FontWeight.w700,
        letterSpacing: -0.2,
      ),
      titleMedium: baseText.titleMedium?.copyWith(
        fontWeight: FontWeight.w600,
      ),
      titleSmall: baseText.titleSmall?.copyWith(
        fontWeight: FontWeight.w600,
      ),
      bodyLarge: baseText.bodyLarge?.copyWith(height: 1.45),
      bodyMedium: baseText.bodyMedium?.copyWith(height: 1.45),
      labelLarge: baseText.labelLarge?.copyWith(fontWeight: FontWeight.w600),
    );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: background,
      textTheme: textTheme,
      appBarTheme: AppBarTheme(
        backgroundColor: background,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: textTheme.headlineSmall?.copyWith(
          color: colorScheme.onSurface,
        ),
      ),
      cardTheme: CardThemeData(
        color: surface,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide(color: border, width: 1),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: surface,
        selectedColor: colorScheme.primaryContainer,
        side: BorderSide(color: border),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
        ),
        labelStyle: textTheme.labelMedium?.copyWith(
          color: colorScheme.onSurface,
          fontWeight: FontWeight.w600,
        ),
        secondaryLabelStyle: textTheme.labelMedium?.copyWith(
          color: colorScheme.onPrimaryContainer,
          fontWeight: FontWeight.w700,
        ),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: surface,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: primary, width: 1.6),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          textStyle: textTheme.labelLarge,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          side: BorderSide(color: border),
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
          textStyle: textTheme.labelLarge,
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: surface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        height: 70,
        indicatorColor: colorScheme.primaryContainer,
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return textTheme.labelSmall?.copyWith(
            fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
            color: selected ? colorScheme.primary : colorScheme.onSurfaceVariant,
          );
        }),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return IconThemeData(
            color: selected ? colorScheme.primary : colorScheme.onSurfaceVariant,
          );
        }),
      ),
      dividerTheme: DividerThemeData(
        color: border,
        thickness: 1,
        space: 1,
      ),
    );
  }
}
