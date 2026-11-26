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
      seedColor: _seedColor,
      brightness: Brightness.dark,
      surface: const Color(0xFF101625),
      surfaceContainerLowest: const Color(0xFF192133),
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
