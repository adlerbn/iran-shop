import 'package:iran_shop_hub/l10n/app_language.dart';
import 'package:iran_shop_hub/core/design_system/app_tokens.dart';
import 'package:iran_shop_hub/core/utils/persian_text_normalizer.dart';
import 'package:iran_shop_hub/features/products/domain/entities/product_summary.dart';
import 'package:material_ui/material_ui.dart';

class AppStockBadge extends StatelessWidget {
  const AppStockBadge({
    required this.stock,
    this.compact = true,
    super.key,
  });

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
          compact ? context.strings.onlyLeft(stock) : context.strings.lowStockLeft(stock),
        ),
      _ => (
          sem.inStockBg,
          sem.inStockFg,
          compact ? context.strings.inStock : context.strings.inStockAvailable(stock),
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

class AppPriceText extends StatelessWidget {
  const AppPriceText({
    required this.price,
    this.style,
    super.key,
  });

  final int price;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    return Text(
      formatPriceToman(price),
      style: style ??
          context.textStyles.titleSmall?.copyWith(
            fontWeight: FontWeight.w800,
            color: context.colors.primary,
          ),
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
    );
  }
}

class AppEmptyState extends StatelessWidget {
  const AppEmptyState({
    required this.icon,
    required this.title,
    required this.subtitle,
    this.actionLabel,
    this.onAction,
    super.key,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(AppSpacing.lg),
              decoration: BoxDecoration(
                color: context.colors.primaryContainer.withValues(alpha: 0.45),
                shape: BoxShape.circle,
              ),
              child: Icon(
                icon,
                size: 44,
                color: context.colors.primary,
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            Text(
              title,
              style: context.textStyles.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSpacing.xs),
            Text(
              subtitle,
              style: context.textStyles.bodyMedium?.copyWith(
                color: context.colors.onSurfaceVariant,
              ),
              textAlign: TextAlign.center,
            ),
            if (actionLabel != null && onAction != null) ...[
              const SizedBox(height: AppSpacing.md),
              FilledButton.tonal(
                onPressed: onAction,
                child: Text(actionLabel!),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class AppErrorState extends StatelessWidget {
  const AppErrorState({
    required this.message,
    required this.onRetry,
    super.key,
  });

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return AppEmptyState(
      icon: Icons.error_outline_rounded,
      title: context.strings.somethingWentWrong,
      subtitle: message,
      actionLabel: context.strings.tryAgain,
      onAction: onRetry,
    );
  }
}

class AppShimmerBox extends StatefulWidget {
  const AppShimmerBox({
    required this.height,
    this.width = double.infinity,
    this.borderRadius = AppRadius.sm,
    super.key,
  });

  final double height;
  final double width;
  final double borderRadius;

  @override
  State<AppShimmerBox> createState() => _AppShimmerBoxState();
}

class _AppShimmerBoxState extends State<AppShimmerBox>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1100),
  )..repeat(reverse: true);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final base = context.colors.surfaceContainerHighest;
    final highlight = context.colors.surfaceContainerLow;
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        return Container(
          width: widget.width,
          height: widget.height,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(widget.borderRadius),
            color: Color.lerp(base, highlight, _controller.value),
          ),
        );
      },
    );
  }
}

StockStatus stockStatusOf(int stock) {
  if (stock <= 0) return StockStatus.outOfStock;
  if (stock <= 5) return StockStatus.lowStock;
  return StockStatus.inStock;
}
