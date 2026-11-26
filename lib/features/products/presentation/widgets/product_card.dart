import 'package:tabler_icons_next/tabler_icons_next.dart' as tabler;
import 'package:iran_shop_hub/core/design_system/widgets/app_icon.dart';
import 'package:iran_shop_hub/l10n/app_language.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iran_shop_hub/core/design_system/app_tokens.dart';
import 'package:iran_shop_hub/core/design_system/widgets/app_common_widgets.dart';
import 'package:iran_shop_hub/core/design_system/widgets/product_image_view.dart';
import 'package:iran_shop_hub/features/cart/presentation/bloc/cart_bloc.dart';
import 'package:iran_shop_hub/features/products/domain/entities/product_summary.dart';
import 'package:material_ui/material_ui.dart';

class ProductCard extends StatelessWidget {
  const ProductCard({
    required this.product,
    required this.onTap,
    required this.onToggleFavorite,
    super.key,
  });

  final ProductSummary product;
  final VoidCallback onTap;
  final VoidCallback onToggleFavorite;

  @override
  Widget build(BuildContext context) {
    final isOutOfStock = product.stock <= 0;

    return RepaintBoundary(
      child: Card(
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.xs),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      Hero(
                        tag: 'product-hero-${product.id}',
                        child: ProductImageView(
                          productId: product.id,
                          categoryId: product.categoryId,
                          networkUrl: product.thumbnailUrl,
                          targetSize: 280,
                          borderRadius: BorderRadius.circular(AppRadius.sm),
                        ),
                      ),
                      Positioned(
                        top: 6,
                        right: 6,
                        child: AppStockBadge(stock: product.stock),
                      ),
                      Positioned(
                        top: 4,
                        left: 4,
                        child: Material(
                          color: context.colors.surface.withValues(alpha: 0.85),
                          shape: const CircleBorder(),
                          child: InkWell(
                            customBorder: const CircleBorder(),
                            onTap: onToggleFavorite,
                            child: Padding(
                              padding: const EdgeInsets.all(6),
                              child: AppIcon(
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
                      Positioned(
                        bottom: 6,
                        left: 6,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 6,
                            vertical: 2,
                          ),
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
                  ),
                ),
                const SizedBox(height: AppSpacing.xs),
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
                Row(
                  children: [
                    Expanded(child: AppPriceText(price: product.price)),
                    BlocSelector<CartBloc, CartState, int>(
                      selector: (state) => state.quantityFor(product.id),
                      builder: (context, qtyInCart) {
                        return IconButton.filledTonal(
                          visualDensity: VisualDensity.compact,
                          tooltip: isOutOfStock
                              ? context.strings.outOfStock
                              : context.strings.addToCart,
                          onPressed: isOutOfStock
                              ? null
                              : () => context
                                  .read<CartBloc>()
                                  .add(CartItemAdded(product)),
                          icon: qtyInCart > 0
                              ? Badge(
                                  label: Text(context.digits(qtyInCart)),
                                  child: const AppIcon(
                                    tabler.ShoppingCartCheck.new,
                                    size: 18,
                                  ),
                                )
                              : const AppIcon(
                                  tabler.ShoppingCartPlus.new,
                                  size: 18,
                                ),
                        );
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
