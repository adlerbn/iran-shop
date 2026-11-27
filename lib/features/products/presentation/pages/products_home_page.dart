import 'package:iran_shop_hub/features/products/presentation/widgets/product_grid_layout.dart';
import 'package:tabler_icons_next/tabler_icons_next.dart' as tabler;
import 'package:iran_shop_hub/core/design_system/widgets/app_icon.dart';
import 'package:iran_shop_hub/l10n/app_language.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:iran_shop_hub/core/design_system/app_tokens.dart';
import 'package:iran_shop_hub/core/design_system/widgets/app_common_widgets.dart';
import 'package:iran_shop_hub/core/utils/persian_text_normalizer.dart';
import 'package:iran_shop_hub/features/notifications/presentation/bloc/notifications_bloc.dart';
import 'package:iran_shop_hub/features/products/domain/entities/product_filter.dart';
import 'package:iran_shop_hub/features/products/presentation/bloc/product_list_bloc.dart';
import 'package:iran_shop_hub/features/products/presentation/bloc/product_list_event.dart';
import 'package:iran_shop_hub/features/products/presentation/bloc/product_list_state.dart';
import 'package:iran_shop_hub/features/products/presentation/widgets/product_card.dart';
import 'package:iran_shop_hub/features/products/presentation/widgets/product_filter_sheet.dart';
import 'package:material_ui/material_ui.dart';

class ProductsHomePage extends StatefulWidget {
  const ProductsHomePage({super.key});

  @override
  State<ProductsHomePage> createState() => _ProductsHomePageState();
}

class _ProductsHomePageState extends State<ProductsHomePage> {
  final ScrollController _scrollController = ScrollController();
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;
    if (_scrollController.position.extentAfter < 450) {
      context.read<ProductListBloc>().add(const ProductListNextPageRequested());
    }
  }

  @override
  void dispose() {
    _scrollController
      ..removeListener(_onScroll)
      ..dispose();
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _openFilterSheet(ProductListState state) async {
    final result = await showModalBottomSheet<ProductFilter>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => ProductFilterSheet(
        initialFilter: state.filter,
        categories: state.categories,
        minBoundPrice: state.minBoundPrice,
        maxBoundPrice: state.maxBoundPrice,
      ),
    );
    if (result != null && mounted) {
      context.read<ProductListBloc>().add(ProductListFilterApplied(result));
    }
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final layout = ProductGridLayout(constraints.maxWidth);
        return Scaffold(
          body: BlocBuilder<ProductListBloc, ProductListState>(
            builder: (context, state) {
              return RefreshIndicator(
                onRefresh: () async {
                  context.read<ProductListBloc>().add(
                    const ProductListRefreshed(),
                  );
                },
                child: CustomScrollView(
                  controller: _scrollController,
                  physics: const AlwaysScrollableScrollPhysics(),
                  slivers: [
                    SliverAppBar(
                      toolbarHeight: 72,
                      floating: true,
                      snap: true,
                      title: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            context.strings.iranShop,
                            style: const TextStyle(fontWeight: FontWeight.w800),
                          ),
                          if (state.totalCatalogCount > 0)
                            Text(
                              context.strings.productsPerPage(
                                state.totalCatalogCount,
                              ),
                              style: context.textStyles.labelSmall?.copyWith(
                                color: context.colors.onSurfaceVariant,
                              ),
                            ),
                        ],
                      ),
                      actions: [
                        BlocSelector<
                          NotificationsBloc,
                          NotificationsState,
                          int
                        >(
                          selector: (s) => s.unreadCount,
                          builder: (context, unread) {
                            return IconButton(
                              tooltip: context.strings.notifications,
                              onPressed: () => context.push('/notifications'),
                              icon: unread > 0
                                  ? Badge(
                                      label: Text(context.digits(unread)),
                                      child: const AppIcon(tabler.Bell.new),
                                    )
                                  : const AppIcon(tabler.Bell.new),
                            );
                          },
                        ),
                        IconButton(
                          tooltip: context.strings.firebaseEventsAndDeepLinks,
                          onPressed: () => context.push('/diagnostics'),
                          icon: const AppIcon(tabler.ReportAnalytics.new),
                        ),
                      ],
                    ),
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(
                          AppSpacing.md,
                          AppSpacing.xs,
                          AppSpacing.md,
                          AppSpacing.xs,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            TextField(
                              controller: _searchController,
                              textInputAction: TextInputAction.search,
                              decoration: InputDecoration(
                                hintText: context.strings.searchProductsByName,
                                prefixIcon: const AppIcon(tabler.Search.new),
                                suffixIcon: state.filter.query.isNotEmpty
                                    ? IconButton(
                                        onPressed: () {
                                          _searchController.clear();
                                          context.read<ProductListBloc>().add(
                                            const ProductListSearchChanged(''),
                                          );
                                        },
                                        icon: const AppIcon(tabler.X.new),
                                      )
                                    : null,
                              ),
                              onChanged: (val) => context
                                  .read<ProductListBloc>()
                                  .add(ProductListSearchChanged(val)),
                            ),
                            const SizedBox(height: AppSpacing.xs),
                            SizedBox(
                              height: 44,
                              child: ListView.separated(
                                scrollDirection: Axis.horizontal,
                                itemCount: state.categories.length + 2,
                                separatorBuilder: (_, _) =>
                                    const SizedBox(width: AppSpacing.xs),
                                itemBuilder: (context, index) {
                                  if (index == 0) {
                                    return FilledButton.icon(
                                      onPressed: () => _openFilterSheet(state),
                                      icon:
                                          state.filter.activeFilterBadgeCount >
                                              0
                                          ? Badge(
                                              label: Text(
                                                context.digits(
                                                  state
                                                      .filter
                                                      .activeFilterBadgeCount,
                                                ),
                                              ),
                                              child: const AppIcon(
                                                tabler
                                                    .AdjustmentsHorizontal
                                                    .new,
                                              ),
                                            )
                                          : const AppIcon(
                                              tabler.AdjustmentsHorizontal.new,
                                            ),
                                      label: Text(context.strings.filter),
                                    );
                                  }
                                  if (index == 1) {
                                    return PopupMenuButton<ProductSortBy>(
                                      tooltip: context.strings.sortBy,
                                      initialValue: state.filter.sortBy,
                                      onSelected: (value) =>
                                          context.read<ProductListBloc>().add(
                                            ProductListFilterApplied(
                                              state.filter.copyWith(
                                                sortBy: value,
                                              ),
                                            ),
                                          ),
                                      itemBuilder: (_) => [
                                        for (final entry in {
                                          ProductSortBy.newest:
                                              context.strings.newestFirst,
                                          ProductSortBy.oldest:
                                              context.strings.oldestFirst,
                                          ProductSortBy.priceAsc:
                                              context.strings.lowestPrice,
                                          ProductSortBy.priceDesc:
                                              context.strings.highestPrice,
                                        }.entries)
                                          PopupMenuItem(
                                            value: entry.key,
                                            child: Text(entry.value),
                                          ),
                                      ],
                                      child: Chip(
                                        label: Text(context.strings.sortBy),
                                      ),
                                    );
                                  }
                                  final cat = state.categories[index - 2];
                                  final isSelected = state.filter.categoryIds
                                      .contains(cat.id);
                                  return FilterChip(
                                    label: Text(cat.title),
                                    selected: isSelected,
                                    onSelected: (selected) {
                                      final nextSet = Set<String>.from(
                                        state.filter.categoryIds,
                                      );
                                      if (selected) {
                                        nextSet.add(cat.id);
                                      } else {
                                        nextSet.remove(cat.id);
                                      }
                                      context.read<ProductListBloc>().add(
                                        ProductListFilterApplied(
                                          state.filter.copyWith(
                                            categoryIds: nextSet,
                                          ),
                                        ),
                                      );
                                    },
                                  );
                                },
                              ),
                            ),
                            if (state.filter.hasActiveFilters) ...[
                              const SizedBox(height: AppSpacing.xs),
                              Wrap(
                                spacing: AppSpacing.xs,
                                runSpacing: AppSpacing.xxs,
                                crossAxisAlignment: WrapCrossAlignment.center,
                                children: [
                                  if (state.filter.minPrice != null ||
                                      state.filter.maxPrice != null)
                                    Chip(
                                      label: Text(
                                        context.strings.priceTo(
                                          formatPriceToman(
                                            state.filter.minPrice ??
                                                state.minBoundPrice,
                                          ),
                                          formatPriceToman(
                                            state.filter.maxPrice ??
                                                state.maxBoundPrice,
                                          ),
                                        ),
                                      ),
                                      onDeleted: () {
                                        context.read<ProductListBloc>().add(
                                          ProductListFilterApplied(
                                            state.filter.copyWith(
                                              minPrice: () => null,
                                              maxPrice: () => null,
                                            ),
                                          ),
                                        );
                                      },
                                    ),
                                  if (state.filter.sortBy !=
                                      ProductSortBy.newest)
                                    Chip(
                                      label: Text(switch (state.filter.sortBy) {
                                        ProductSortBy.newest =>
                                          context.strings.newestFirst,
                                        ProductSortBy.oldest =>
                                          context.strings.oldestFirst,
                                        ProductSortBy.priceAsc =>
                                          context.strings.lowestPrice,
                                        ProductSortBy.priceDesc =>
                                          context.strings.highestPrice,
                                      }),
                                      onDeleted: () {
                                        context.read<ProductListBloc>().add(
                                          ProductListFilterApplied(
                                            state.filter.copyWith(
                                              sortBy: ProductSortBy.newest,
                                            ),
                                          ),
                                        );
                                      },
                                    ),
                                  TextButton.icon(
                                    onPressed: () {
                                      _searchController.clear();
                                      context.read<ProductListBloc>().add(
                                        const ProductListFiltersCleared(),
                                      );
                                    },
                                    icon: const AppIcon(
                                      tabler.FilterOff.new,
                                      size: 16,
                                    ),
                                    label: Text(context.strings.removeFilters),
                                  ),
                                ],
                              ),
                            ],
                            Padding(
                              padding: const EdgeInsets.only(
                                top: AppSpacing.xs,
                              ),
                              child: Text(
                                context.strings.matchingProductCount(
                                  state.products.length,
                                  state.totalMatchingCount,
                                ),
                                style: context.textStyles.bodySmall?.copyWith(
                                  color: context.colors.onSurfaceVariant,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    if (state.status == ProductListStatus.loading &&
                        state.products.isEmpty)
                      SliverPadding(
                        padding: const EdgeInsets.all(AppSpacing.md),
                        sliver: SliverGrid.builder(
                          itemCount: 6,
                          gridDelegate: layout.delegate,
                          itemBuilder: (_, _) => const AppShimmerBox(
                            height: 270,
                            borderRadius: AppRadius.md,
                          ),
                        ),
                      )
                    else if (state.status == ProductListStatus.failure)
                      SliverFillRemaining(
                        hasScrollBody: false,
                        child: AppErrorState(
                          message:
                              state.errorMessage ??
                              context.strings.unknownError,
                          onRetry: () => context.read<ProductListBloc>().add(
                            const ProductListStarted(),
                          ),
                        ),
                      )
                    else if (state.products.isEmpty)
                      SliverFillRemaining(
                        hasScrollBody: false,
                        child: AppEmptyState(
                          icon: tabler.SearchOff.new,
                          title: context.strings.noProductsMatch,
                          subtitle: context
                              .strings
                              .tryAnotherSearchCategoryOrPriceRange,
                          actionLabel: context.strings.clearFilters,
                          onAction: () {
                            _searchController.clear();
                            context.read<ProductListBloc>().add(
                              const ProductListFiltersCleared(),
                            );
                          },
                        ),
                      )
                    else ...[
                      SliverPadding(
                        padding: const EdgeInsets.all(AppSpacing.md),
                        sliver: SliverGrid.builder(
                          itemCount: state.products.length,
                          gridDelegate: layout.delegate,
                          itemBuilder: (context, index) {
                            final product = state.products[index];
                            return ProductCard(
                              horizontal: layout.horizontal,
                              product: product,
                              onTap: () =>
                                  context.push('/products/${product.id}'),
                              onToggleFavorite: () => context
                                  .read<ProductListBloc>()
                                  .add(ProductListFavoriteToggled(product)),
                            );
                          },
                        ),
                      ),
                      SliverToBoxAdapter(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            vertical: AppSpacing.lg,
                          ),
                          child: Center(
                            child: state.isLoadingMore
                                ? const CircularProgressIndicator()
                                : !state.hasMore
                                ? Text(
                                    context.strings.endOfListProducts(
                                      state.products.length,
                                    ),
                                    style: context.textStyles.bodySmall
                                        ?.copyWith(
                                          color:
                                              context.colors.onSurfaceVariant,
                                        ),
                                  )
                                : const SizedBox.shrink(),
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              );
            },
          ),
        );
      },
    );
  }
}
