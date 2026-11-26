import 'package:iran_shop_hub/l10n/app_language.dart';
import 'package:iran_shop_hub/core/design_system/app_tokens.dart';
import 'package:iran_shop_hub/features/products/domain/entities/product_summary.dart';
import 'package:material_ui/material_ui.dart';

class AppStockBadge extends StatelessWidget {
  const AppStockBadge({required this.stock, this.compact = true, super.key});

  final int stock;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final sem = context.semanticColors;
    final (bg, fg, label) = switch (stock) {
      <= 0 => (sem.outOfStockBg, sem.outOfStockFg, context.strings.outOfStock),
      <= 5 => (
        sem.lowStockBg,
        sem.lowStockFg,
        compact
            ? context.strings.onlyLeft(stock)
            : context.strings.lowStockLeft(stock),
      ),
      _ => (
        sem.inStockBg,
        sem.inStockFg,
        compact
            ? context.strings.inStock
            : context.strings.inStockAvailable(stock),
      ),
    };

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.xs,
        vertical: 3,
      ),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(AppRadius.pill),
      ),
      child: Text(
        label,
        style: context.textStyles.labelSmall?.copyWith(
          color: fg,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

StockStatus stockStatusOf(int stock) {
  if (stock <= 0) return StockStatus.outOfStock;
  if (stock <= 5) return StockStatus.lowStock;
  return StockStatus.inStock;
}
