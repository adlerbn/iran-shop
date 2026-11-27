import 'package:iran_shop_hub/core/design_system/app_tokens.dart';
import 'package:material_ui/material_ui.dart';

class AppTheme {
  const AppTheme._();

  static const Color _seedColor = Color(0xFF2463EB);

  static ThemeData light() {
    final scheme = ColorScheme.fromSeed(
      seedColor: _seedColor,
      primary: const Color(0xFF205AD3),
      onPrimary: Colors.white,
      primaryContainer: const Color(0xFFE7EFFF),
      onPrimaryContainer: const Color(0xFF173D88),
      secondaryContainer: const Color(0xFFE7EFFF),
      onSecondaryContainer: const Color(0xFF173D88),
      surface: const Color(0xFFFAFAFB),
      onSurface: const Color(0xFF293056),
      onSurfaceVariant: const Color(0xFF565D70),
      surfaceContainerLowest: Colors.white,
    );
    return _buildTheme(scheme, AppSemanticColors.light);
  }

  static ThemeData dark() {
    final scheme = ColorScheme.fromSeed(
      seedColor: Colors.grey,
      dynamicSchemeVariant: DynamicSchemeVariant.monochrome,
      brightness: Brightness.dark,
      surface: const Color(0xFF0C0C0C),
      surfaceDim: const Color(0xFF0C0C0C),
      surfaceContainerLowest: const Color(0xFF181818),
      surfaceContainerLow: const Color(0xFF1C1C1C),
      surfaceContainer: const Color(0xFF222222),
      surfaceContainerHigh: const Color(0xFF282828),
      surfaceContainerHighest: const Color(0xFF303030),
      surfaceBright: const Color(0xFF383838),
      surfaceTint: Colors.transparent,
      onSurface: const Color(0xFFEDEDED),
      onSurfaceVariant: const Color(0xFFB4B4B4),
      primary: const Color(0xFFE6E6E6),
      onPrimary: const Color(0xFF171717),
      primaryContainer: const Color(0xFF383838),
      onPrimaryContainer: const Color(0xFFF1F1F1),
      outline: const Color(0xFF787878),
      outlineVariant: const Color(0xFF393939),
    );
    return _buildTheme(scheme, AppSemanticColors.dark);
  }

  static ThemeData _buildTheme(ColorScheme scheme, AppSemanticColors semantic) {
    return ThemeData(
      useMaterial3: true,
      fontFamily: 'IRANYekan',
      colorScheme: scheme,
      extensions: [semantic],
      scaffoldBackgroundColor: scheme.surface,
      appBarTheme: AppBarTheme(
        centerTitle: false,
        elevation: 0,
        scrolledUnderElevation: 1,
        backgroundColor: scheme.surfaceContainerLowest,
        foregroundColor: scheme.onSurface,
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: scheme.surfaceContainerLowest,
        indicatorColor: scheme.primaryContainer,
        elevation: 0,
      ),
      navigationRailTheme: NavigationRailThemeData(
        backgroundColor: scheme.surfaceContainerLowest,
        indicatorColor: scheme.primaryContainer,
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        color: scheme.surfaceContainerLowest,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.md),
          side: BorderSide(color: semantic.cardBorder),
        ),
        margin: EdgeInsets.zero,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: scheme.surfaceContainerLowest,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.md),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.md),
          borderSide: BorderSide(color: semantic.cardBorder),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.md),
          borderSide: BorderSide(color: scheme.primary, width: 1.5),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.sm,
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadius.md),
          ),
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.lg,
            vertical: AppSpacing.sm,
          ),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: scheme.surfaceContainerLowest,
        selectedColor: scheme.primaryContainer,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.sm),
        ),
      ),
    );
  }
}
