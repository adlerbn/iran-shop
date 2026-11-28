import 'package:iran_shop_hub/core/design_system/widgets/tab_header.dart';
import 'package:iran_shop_hub/features/products/presentation/widgets/product_grid_layout.dart';
import 'package:tabler_icons_next/tabler_icons_next.dart' as tabler;
import 'package:iran_shop_hub/l10n/app_language.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:iran_shop_hub/core/design_system/app_tokens.dart';
import 'package:iran_shop_hub/core/design_system/widgets/app_common_widgets.dart';
import 'package:iran_shop_hub/features/favorites/presentation/bloc/favorites_cubit.dart';
import 'package:iran_shop_hub/features/products/presentation/widgets/product_card.dart';
import 'package:material_ui/material_ui.dart';

class FavoritesPage extends StatelessWidget {
  const FavoritesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final subtitle = context.select<FavoritesCubit, int>(
      (bloc) => bloc.state.items.length,
    );
    final header = TabHeader(
      subtitle: context.strings.products(subtitle),
      title: context.strings.favorites,
    );
    return Scaffold(
      body: BlocBuilder<FavoritesCubit, FavoritesState>(
        builder: (context, state) {
          if (state.isLoading) {
            return CustomScrollView(
              slivers: [
                header,
                const SliverFillRemaining(
                  child: Center(child: CircularProgressIndicator()),
                ),
              ],
            );
          }
          if (state.items.isEmpty) {
            return CustomScrollView(
              slivers: [
                header,
                SliverFillRemaining(
                  hasScrollBody: false,
                  child: AppEmptyState(
                    icon: tabler.Heart.new,
                    title: context.strings.yourFavoritesListIsEmpty,
                    subtitle: context.strings.tapTheHeartOnAProductTo,
                    actionLabel: context.strings.browseProducts,
                    onAction: () => context.go('/products'),
                  ),
                ),
              ],
            );
          }

          return LayoutBuilder(
            builder: (context, constraints) {
              final layout = ProductGridLayout(constraints.maxWidth);
              return CustomScrollView(
                slivers: [
                  header,
                  SliverPadding(
                    padding: const EdgeInsets.all(AppSpacing.md),
                    sliver: SliverGrid.builder(
                      itemCount: state.items.length,
                      gridDelegate: layout.delegate,
                      itemBuilder: (context, index) {
                        final product = state.items[index];
                        return ProductCard(
                          horizontal: layout.horizontal,
                          product: product,
                          onTap: () => context.push('/products/${product.id}'),
                          onToggleFavorite: () => context
                              .read<FavoritesCubit>()
                              .removeFavorite(product),
                        );
                      },
                    ),
                  ),
                ],
              );
            },
          );
        },
      ),
    );
  }
}
