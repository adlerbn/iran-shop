import 'package:iran_shop_hub/l10n/app_language.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iran_shop_hub/core/design_system/app_tokens.dart';
import 'package:iran_shop_hub/core/design_system/widgets/app_common_widgets.dart';
import 'package:iran_shop_hub/core/utils/persian_text_normalizer.dart';
import 'package:iran_shop_hub/features/cart/presentation/bloc/cart_bloc.dart';
import 'package:iran_shop_hub/features/products/presentation/bloc/product_detail_bloc.dart';
import 'package:iran_shop_hub/features/products/presentation/pages/product_gallery_page.dart';
import 'package:iran_shop_hub/features/products/presentation/widgets/product_gallery_carousel.dart';
import 'package:material_ui/material_ui.dart';

class ProductDetailView extends StatelessWidget {
  const ProductDetailView({super.key, required this.productId});

  final int productId;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProductDetailBloc, ProductDetailState>(
      builder: (context, state) {
        if (state.status == ProductDetailStatus.loading ||
            state.status == ProductDetailStatus.initial) {
          return Scaffold(
            appBar: AppBar(title: Text(context.strings.productDetails)),
            body: const Center(child: CircularProgressIndicator()),
          );
        }

        if (state.status == ProductDetailStatus.notFound) {
          return Scaffold(
            appBar: AppBar(title: Text(context.strings.productDetails)),
            body: AppEmptyState(
              icon: Icons.inventory_2_outlined,
              title: context.strings.productNotFoundSummary,
              subtitle: context.strings.thisProductMayHaveBeenRemovedOr,
            ),
          );
        }

        if (state.status == ProductDetailStatus.failure || state.detail == null) {
          return Scaffold(
            appBar: AppBar(title: Text(context.strings.productDetails)),
            body: AppErrorState(
              message: state.errorMessage ?? context.strings.couldNotLoadThisProduct,
              onRetry: () => context
                  .read<ProductDetailBloc>()
                  .add(ProductDetailRequested(productId)),
            ),
          );
        }

        final detail = state.detail!;
        final product = detail.summary;
        final isOutOfStock = product.stock <= 0;

        return Scaffold(
          appBar: AppBar(
            title: Text(
              context.digits(product.name),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            actions: [
              IconButton(
                tooltip: product.isFavorite
                    ? context.strings.removeFromFavorites
                    : context.strings.addToFavorites,
                onPressed: () => context
                    .read<ProductDetailBloc>()
                    .add(const ProductDetailFavoriteToggled()),
                icon: Icon(
                  product.isFavorite
                      ? Icons.favorite_rounded
                      : Icons.favorite_border_rounded,
                  color: product.isFavorite ? Colors.redAccent : null,
                ),
              ),
            ],
          ),
          body: SingleChildScrollView(
            padding: const EdgeInsets.only(bottom: 96),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ProductGalleryCarousel(
                  productId: product.id,
                  categoryId: product.categoryId,
                  images: detail.images,
                  selectedIndex: state.selectedImageIndex,
                  onIndexChanged: (idx) => context
                      .read<ProductDetailBloc>()
                      .add(ProductDetailImageSelected(idx)),
                  onOpenFullscreen: (idx) {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => FullscreenImageViewerPage(
                          productId: product.id,
                          categoryId: product.categoryId,
                          images: detail.images,
                          initialIndex: idx,
                        ),
                      ),
                    );
                  },
                  onOpenAllGrid: () {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => ProductGalleryGridPage(
                          productId: product.id,
                          productName: context.digits(product.name),
                          categoryId: product.categoryId,
                          images: detail.images,
                        ),
                      ),
                    );
                  },
                ),
                Padding(
                  padding: const EdgeInsets.all(AppSpacing.md),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Wrap(
                        spacing: AppSpacing.xs,
                        runSpacing: AppSpacing.xs,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          Chip(
                            label: Text(product.categoryName),
                            avatar: const Icon(Icons.category_outlined, size: 16),
                          ),
                          AppStockBadge(stock: product.stock, compact: false),
                          Chip(
                            label: Text(context.strings.images(detail.images.length)),
                            avatar: const Icon(
                              Icons.collections_outlined,
                              size: 16,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      Text(
                        context.digits(product.name),
                        style: context.textStyles.headlineSmall?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      Text(
                        context.strings.addedOn(formatDateShort(product.createdAt)),
                        style: context.textStyles.bodySmall?.copyWith(
                          color: context.colors.onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.md),
                      Card(
                        child: Padding(
                          padding: const EdgeInsets.all(AppSpacing.md),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                context.strings.productDescription,
                                style: context.textStyles.titleMedium?.copyWith(
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(height: AppSpacing.xs),
                              Text(
                                context.digits(detail.description),
                                style: context.textStyles.bodyMedium?.copyWith(
                                  height: 1.6,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: AppSpacing.md),
                      Card(
                        child: Padding(
                          padding: const EdgeInsets.all(AppSpacing.md),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                context.strings.specifications,
                                style: context.textStyles.titleMedium?.copyWith(
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(height: AppSpacing.sm),
                              ...detail.specs.map(
                                (spec) => Padding(
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 6,
                                  ),
                                  child: Row(
                                    children: [
                                      Expanded(
                                        flex: 2,
                                        child: Text(
                                          spec.label,
                                          style: context.textStyles.bodyMedium
                                              ?.copyWith(
                                            color:
                                                context.colors.onSurfaceVariant,
                                          ),
                                        ),
                                      ),
                                      Expanded(
                                        flex: 3,
                                        child: Text(
                                          context.digits(spec.value),
                                          style: context.textStyles.bodyMedium
                                              ?.copyWith(
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          bottomNavigationBar: SafeArea(
            child: Container(
              padding: const EdgeInsets.all(AppSpacing.md),
              decoration: BoxDecoration(
                color: context.colors.surface,
                border: Border(
                  top: BorderSide(color: context.semanticColors.cardBorder),
                ),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          context.strings.retailPrice,
                          style: context.textStyles.labelSmall?.copyWith(
                            color: context.colors.onSurfaceVariant,
                          ),
                        ),
                        AppPriceText(
                          price: product.price,
                          style: context.textStyles.titleMedium?.copyWith(
                            fontWeight: FontWeight.w800,
                            color: context.colors.primary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  BlocSelector<CartBloc, CartState, int>(
                    selector: (s) => s.quantityFor(product.id),
                    builder: (context, qtyInCart) {
                      if (qtyInCart > 0) {
                        return Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton.filledTonal(
                              onPressed: () => context
                                  .read<CartBloc>()
                                  .add(CartItemAdded(product, delta: -1)),
                              icon: Icon(
                                qtyInCart == 1
                                    ? Icons.delete_outline_rounded
                                    : Icons.remove_rounded,
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: AppSpacing.sm,
                              ),
                              child: Text(
                                context.digits('$qtyInCart'),
                                style: context.textStyles.titleMedium?.copyWith(
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ),
                            IconButton.filled(
                              onPressed: qtyInCart >= product.stock
                                  ? null
                                  : () => context
                                      .read<CartBloc>()
                                      .add(CartItemAdded(product)),
                              icon: const Icon(Icons.add_rounded),
                            ),
                          ],
                        );
                      }

                      return FilledButton.icon(
                        onPressed: isOutOfStock
                            ? null
                            : () => context
                                .read<CartBloc>()
                                .add(CartItemAdded(product)),
                        icon: const Icon(Icons.add_shopping_cart_rounded),
                        label: Text(
                          isOutOfStock ? context.strings.outOfStock : context.strings.addToCart,
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
