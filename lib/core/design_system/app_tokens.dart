import 'package:material_ui/material_ui.dart';

class AppSpacing {
  const AppSpacing._();

  static const double xxs = 4;
  static const double xs = 8;
  static const double sm = 12;
  static const double md = 16;
  static const double lg = 24;
  static const double xl = 32;
}

class AppRadius {
  const AppRadius._();

  static const double sm = 8;
  static const double md = 14;
  static const double lg = 20;
  static const double pill = 999;
}

@immutable
class AppSemanticColors extends ThemeExtension<AppSemanticColors> {
  const AppSemanticColors({
    required this.inStockBg,
    required this.inStockFg,
    required this.lowStockBg,
    required this.lowStockFg,
    required this.outOfStockBg,
    required this.outOfStockFg,
    required this.accentAmber,
    required this.cardBorder,
  });

  final Color inStockBg;
  final Color inStockFg;
  final Color lowStockBg;
  final Color lowStockFg;
  final Color outOfStockBg;
  final Color outOfStockFg;
  final Color accentAmber;
  final Color cardBorder;

  static const light = AppSemanticColors(
    inStockBg: Color(0xFFDCFCE7),
    inStockFg: Color(0xFF166534),
    lowStockBg: Color(0xFFFEF3C7),
    lowStockFg: Color(0xFF92400E),
    outOfStockBg: Color(0xFFFEE2E2),
    outOfStockFg: Color(0xFF991B1B),
    accentAmber: Color(0xFFD97706),
    cardBorder: Color(0xFFE2E8F0),
  );

  static const dark = AppSemanticColors(
    inStockBg: Color(0xFF064E3B),
    inStockFg: Color(0xFFA7F3D0),
    lowStockBg: Color(0xFF78350F),
    lowStockFg: Color(0xFFFDE68A),
    outOfStockBg: Color(0xFF7F1D1D),
    outOfStockFg: Color(0xFFFECACA),
    accentAmber: Color(0xFFFBBF24),
    cardBorder: Color(0xFF1E293B),
  );

  @override
  AppSemanticColors copyWith({
    Color? inStockBg,
    Color? inStockFg,
    Color? lowStockBg,
    Color? lowStockFg,
    Color? outOfStockBg,
    Color? outOfStockFg,
    Color? accentAmber,
    Color? cardBorder,
  }) {
    return AppSemanticColors(
      inStockBg: inStockBg ?? this.inStockBg,
      inStockFg: inStockFg ?? this.inStockFg,
      lowStockBg: lowStockBg ?? this.lowStockBg,
      lowStockFg: lowStockFg ?? this.lowStockFg,
      outOfStockBg: outOfStockBg ?? this.outOfStockBg,
      outOfStockFg: outOfStockFg ?? this.outOfStockFg,
      accentAmber: accentAmber ?? this.accentAmber,
      cardBorder: cardBorder ?? this.cardBorder,
    );
  }

  @override
  AppSemanticColors lerp(ThemeExtension<AppSemanticColors>? other, double t) {
    if (other is! AppSemanticColors) return this;
    return AppSemanticColors(
      inStockBg: Color.lerp(inStockBg, other.inStockBg, t) ?? inStockBg,
      inStockFg: Color.lerp(inStockFg, other.inStockFg, t) ?? inStockFg,
      lowStockBg: Color.lerp(lowStockBg, other.lowStockBg, t) ?? lowStockBg,
      lowStockFg: Color.lerp(lowStockFg, other.lowStockFg, t) ?? lowStockFg,
      outOfStockBg:
          Color.lerp(outOfStockBg, other.outOfStockBg, t) ?? outOfStockBg,
      outOfStockFg:
          Color.lerp(outOfStockFg, other.outOfStockFg, t) ?? outOfStockFg,
      accentAmber: Color.lerp(accentAmber, other.accentAmber, t) ?? accentAmber,
      cardBorder: Color.lerp(cardBorder, other.cardBorder, t) ?? cardBorder,
    );
  }
}

extension AppThemeX on BuildContext {
  AppSemanticColors get semanticColors =>
      Theme.of(this).extension<AppSemanticColors>() ?? AppSemanticColors.light;

  ColorScheme get colors => Theme.of(this).colorScheme;
  TextTheme get textStyles => Theme.of(this).textTheme;
}
