import 'package:iran_shop_hub/core/design_system/product_image_sizes.dart';
import 'package:tabler_icons_next/tabler_icons_next.dart' as tabler;
import 'package:iran_shop_hub/core/design_system/widgets/app_icon.dart';
import 'package:iran_shop_hub/l10n/app_language.dart';
import 'package:iran_shop_hub/core/design_system/app_tokens.dart';
import 'package:iran_shop_hub/core/design_system/widgets/app_common_widgets.dart';
import 'package:iran_shop_hub/core/design_system/widgets/product_image_view.dart';
import 'package:iran_shop_hub/features/products/domain/entities/product_summary.dart';
import 'package:material_ui/material_ui.dart';

class ProductCard extends StatelessWidget {
  const ProductCard({
    required this.product,
    required this.onTap,
    required this.onToggleFavorite,
    this.horizontal = false,
    super.key,
  });

  final bool horizontal;
  final ProductSummary product;
  final VoidCallback onTap;
  final VoidCallback onToggleFavorite;

  @override
  Widget build(BuildContext context) {
    final favoriteAction = product.isFavorite
        ? context.strings.removeFromFavorites
        : context.strings.addToFavorites;
    final artwork = Stack(
      fit: StackFit.expand,
      children: [
        Hero(
          tag: 'product-hero-${product.id}',
          child: ProductImageView(
            productId: product.id,
            categoryId: product.categoryId,
            networkUrl: product.thumbnailUrl,
            targetSize: ProductImageSizes.card,
            borderRadius: BorderRadius.circular(AppRadius.sm),
          ),
        ),

        PositionedDirectional(
          top: 4,
          end: 4,
          child: Material(
            color: context.colors.surface.withValues(alpha: 0.85),
            shape: const CircleBorder(),
            child: Semantics(
              identifier: 'favorite-${product.id}',
              button: true,
              selected: product.isFavorite,
              excludeSemantics: true,
              label: favoriteAction,
              onTap: onToggleFavorite,
              child: IconButton(
                tooltip: favoriteAction,
                onPressed: onToggleFavorite,
                icon: AppIcon(
                  product.isFavorite
                      ? tabler.HeartFilled.new
                      : tabler.Heart.new,
                  size: 18,
                  color: product.isFavorite
                      ? Colors.redAccent
                      : context.colors.onSurfaceVariant,
                ),
              ),
            ),
          ),
        ),
        PositionedDirectional(
          bottom: 6,
          start: 6,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
            decoration: BoxDecoration(
              color: Colors.black.withValues(alpha: 0.58),
              borderRadius: BorderRadius.circular(AppRadius.pill),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const AppIcon(
                  tabler.LibraryPhoto.new,
                  size: 11,
                  color: Colors.white,
                ),
                const SizedBox(width: 3),
                Text(
                  context.digits('${product.imageCount}'),
                  style: context.textStyles.labelSmall?.copyWith(
                    color: Colors.white,
                    fontSize: 10,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
    final summary = Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          product.categoryName,
          style: context.textStyles.labelSmall?.copyWith(
            color: context.colors.primary,
            fontWeight: FontWeight.w600,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: 2),
        Text(
          context.digits(product.name),
          style: context.textStyles.bodyMedium?.copyWith(
            fontWeight: FontWeight.w600,
            height: 1.25,
          ),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: AppSpacing.xs),
        AppStockBadge(stock: product.stock),
        const SizedBox(height: 4),
        AppPriceText(price: product.price),
      ],
    );
    return RepaintBoundary(
      child: Card(
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.sm),
            child: horizontal
                ? Row(
                    children: [
                      SizedBox(width: 108, height: 124, child: artwork),
                      const SizedBox(width: AppSpacing.md),
                      Expanded(child: summary),
                    ],
                  )
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Expanded(child: artwork),
                      const SizedBox(height: AppSpacing.xs),
                      summary,
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}
