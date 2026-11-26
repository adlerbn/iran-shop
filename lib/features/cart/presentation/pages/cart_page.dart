import 'package:tabler_icons_next/tabler_icons_next.dart' as tabler;
import 'package:iran_shop_hub/core/design_system/widgets/app_icon.dart';
import 'package:iran_shop_hub/l10n/app_language.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:iran_shop_hub/core/design_system/app_tokens.dart';
import 'package:iran_shop_hub/core/design_system/widgets/app_common_widgets.dart';
import 'package:iran_shop_hub/core/design_system/widgets/product_image_view.dart';
import 'package:iran_shop_hub/core/utils/persian_text_normalizer.dart';
import 'package:iran_shop_hub/features/cart/presentation/bloc/cart_bloc.dart';
import 'package:material_ui/material_ui.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          context.strings.cart,
          style: const TextStyle(fontWeight: FontWeight.w800),
        ),
        actions: [
          BlocSelector<CartBloc, CartState, bool>(
            selector: (s) => s.items.isNotEmpty,
            builder: (context, hasItems) {
              if (!hasItems) return const SizedBox.shrink();
              return TextButton.icon(
                onPressed: () =>
                    context.read<CartBloc>().add(const CartCleared()),
                icon: const AppIcon(tabler.TrashX.new),
                label: Text(context.strings.clearCart),
              );
            },
          ),
        ],
      ),
      body: BlocBuilder<CartBloc, CartState>(
        builder: (context, state) {
          if (state.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state.items.isEmpty) {
            return AppEmptyState(
              icon: tabler.ShoppingCart.new,
              title: context.strings.yourCartIsEmpty,
              subtitle:
                  context.strings.addProductsToYourCartYourItems,
              actionLabel: context.strings.browseTheShop,
              onAction: () => context.go('/products'),
            );
          }

          return Column(
            children: [
              Expanded(
                child: ListView.separated(
                  padding: const EdgeInsets.all(AppSpacing.md),
                  itemCount: state.items.length,
                  separatorBuilder: (_, _) =>
                      const SizedBox(height: AppSpacing.sm),
                  itemBuilder: (context, index) {
                    final item = state.items[index];
                    final product = item.product;

                    return Card(
                      child: InkWell(
                        borderRadius: BorderRadius.circular(AppRadius.md),
                        onTap: () => context.push('/products/${product.id}'),
                        child: Padding(
                          padding: const EdgeInsets.all(AppSpacing.sm),
                          child: Row(
                            children: [
                              SizedBox(
                                width: 88,
                                height: 88,
                                child: ProductImageView(
                                  productId: product.id,
                                  categoryId: product.categoryId,
                                  targetSize: 180,
                                  borderRadius:
                                      BorderRadius.circular(AppRadius.sm),
                                ),
                              ),
                              const SizedBox(width: AppSpacing.sm),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      context.digits(product.name),
                                      style: context.textStyles.titleSmall
                                          ?.copyWith(
                                        fontWeight: FontWeight.w700,
                                      ),
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      context.strings.unitPriceAndStock(product.stock, formatPriceToman(product.price)),
                                      style:
                                          context.textStyles.bodySmall?.copyWith(
                                        color: context.colors.onSurfaceVariant,
                                      ),
                                    ),
                                    const SizedBox(height: AppSpacing.xs),
                                    Row(
                                      children: [
                                        IconButton.filledTonal(
                                          visualDensity: VisualDensity.compact,
                                          onPressed: () {
                                            if (item.quantity <= 1) {
                                              context.read<CartBloc>().add(
                                                    CartItemRemoved(product.id),
                                                  );
                                            } else {
                                              context.read<CartBloc>().add(
                                                    CartItemQuantityUpdated(
                                                      product.id,
                                                      item.quantity - 1,
                                                    ),
                                                  );
                                            }
                                          },
                                          icon: AppIcon(
                                            item.quantity <= 1
                                                ? tabler.Trash.new
                                                : tabler.Minus.new,
                                            size: 18,
                                          ),
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: AppSpacing.sm,
                                          ),
                                          child: Text(
                                            context.digits('${item.quantity}'),
                                            style: context.textStyles.titleMedium
                                                ?.copyWith(
                                              fontWeight: FontWeight.w800,
                                            ),
                                          ),
                                        ),
                                        IconButton.filled(
                                          visualDensity: VisualDensity.compact,
                                          onPressed: item.canIncrement
                                              ? () => context
                                                  .read<CartBloc>()
                                                  .add(
                                                    CartItemQuantityUpdated(
                                                      product.id,
                                                      item.quantity + 1,
                                                    ),
                                                  )
                                              : null,
                                          icon: const AppIcon(
                                            tabler.Plus.new,
                                            size: 18,
                                          ),
                                        ),
                                        const Spacer(),
                                        AppPriceText(price: item.lineTotal),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
              Container(
                padding: const EdgeInsets.all(AppSpacing.md),
                decoration: BoxDecoration(
                  color: context.colors.surfaceContainerLowest,
                  border: Border(
                    top: BorderSide(color: context.semanticColors.cardBorder),
                  ),
                ),
                child: SafeArea(
                  top: false,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            context.strings.totalQuantity,
                            style: context.textStyles.bodyMedium,
                          ),
                          Text(
                            context.strings.itemsSummary(state.totalItemsCount),
                            style: context.textStyles.titleSmall?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            context.strings.orderTotal,
                            style: context.textStyles.titleMedium?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          AppPriceText(
                            price: state.totalPrice,
                            unitSize: 16,
                            style: context.textStyles.titleLarge?.copyWith(
                              fontWeight: FontWeight.w900,
                              color: context.colors.primary,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      SizedBox(
                        width: double.infinity,
                        child: FilledButton.icon(
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  context.strings.demoOrderPlacedForItemsTotaling(state.totalItemsCount, formatPriceToman(state.totalPrice)),
                                ),
                              ),
                            );
                            context.read<CartBloc>().add(const CartCleared());
                          },
                          icon: const AppIcon(tabler.CircleCheck.new),
                          label: Text(context.strings.placeDemoOrder),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
