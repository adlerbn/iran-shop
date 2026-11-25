import 'package:iran_shop_hub/l10n/app_language.dart';
import 'dart:async';

import 'package:injectable/injectable.dart';
import 'package:bloc/bloc.dart';
import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:iran_shop_hub/core/analytics/analytics_service.dart';
import 'package:iran_shop_hub/core/analytics/crash_reporting_service.dart';
import 'package:iran_shop_hub/features/favorites/domain/repositories/favorites_repository.dart';
import 'package:iran_shop_hub/features/products/domain/entities/product_filter.dart';
import 'package:iran_shop_hub/features/products/domain/repositories/product_repository.dart';
import 'package:iran_shop_hub/features/products/presentation/bloc/product_list_event.dart';
import 'package:iran_shop_hub/features/products/presentation/bloc/product_list_state.dart';

@injectable
class ProductListBloc extends Bloc<ProductListEvent, ProductListState> {
  ProductListBloc({
    required this._productRepository,
    required this._favoritesRepository,
    required this._analytics,
    required this._crashReporting,
  })  : super(const ProductListState()) {
    on<ProductListStarted>(_onStarted);
    on<ProductListRefreshed>(_onRefreshed, transformer: restartable());
    on<ProductListNextPageRequested>(
      _onNextPageRequested,
      transformer: droppable(),
    );
    on<ProductListSearchChanged>(_onSearchChanged, transformer: restartable());
    on<ProductListFilterApplied>(_onFilterApplied, transformer: restartable());
    on<ProductListFiltersCleared>(
      _onFiltersCleared,
      transformer: restartable(),
    );
    on<ProductListFavoriteToggled>(_onFavoriteToggled);
    on<ProductListFavoritesSynced>(_onFavoritesSynced);

    _favoriteIdsSub = _productRepository.watchFavoriteIds().listen(
          (ids) => add(ProductListFavoritesSynced(ids)),
        );
  }

  final ProductRepository _productRepository;
  final FavoritesRepository _favoritesRepository;
  final AnalyticsService _analytics;
  final CrashReportingService _crashReporting;
  StreamSubscription<Set<int>>? _favoriteIdsSub;

  static const int pageSize = 20;

  Future<void> _onStarted(
    ProductListStarted event,
    Emitter<ProductListState> emit,
  ) async {
    emit(state.copyWith(status: ProductListStatus.loading, errorMessage: () => null));
    try {
      final categories = await _productRepository.getCategories();
      final bounds = await _productRepository.getPriceBounds();
      final totalCatalog = await _productRepository.getTotalProductCount();
      final firstPage = await _productRepository.fetchProductsPage(
        filter: state.filter,
        page: 0,
      );

      emit(
        state.copyWith(
          status: ProductListStatus.loaded,
          categories: categories,
          minBoundPrice: bounds.minPrice,
          maxBoundPrice: bounds.maxPrice,
          totalCatalogCount: totalCatalog,
          products: firstPage.items,
          totalMatchingCount: firstPage.totalMatchingCount,
          hasMore: firstPage.hasMore,
          currentPage: 0,
          isLoadingMore: false,
        ),
      );
    } catch (e, st) {
      await _crashReporting.recordError(e, st, reason: 'ProductListStarted');
      emit(
        state.copyWith(
          status: ProductListStatus.failure,
          errorMessage: () => appLanguage.strings.couldNotLoadProducts(e),
        ),
      );
    }
  }

  Future<void> _onRefreshed(
    ProductListRefreshed event,
    Emitter<ProductListState> emit,
  ) async {
    await _reloadFirstPage(state.filter, emit);
  }

  Future<void> _onNextPageRequested(
    ProductListNextPageRequested event,
    Emitter<ProductListState> emit,
  ) async {
    if (!state.hasMore ||
        state.isLoadingMore ||
        state.status != ProductListStatus.loaded) {
      return;
    }

    emit(state.copyWith(isLoadingMore: true));
    try {
      final nextPage = state.currentPage + 1;
      final pageResult = await _productRepository.fetchProductsPage(
        filter: state.filter,
        page: nextPage,
      );

      emit(
        state.copyWith(
          products: [...state.products, ...pageResult.items],
          currentPage: nextPage,
          hasMore: pageResult.hasMore,
          totalMatchingCount: pageResult.totalMatchingCount,
          isLoadingMore: false,
        ),
      );
    } catch (e, st) {
      await _crashReporting.recordError(
        e,
        st,
        reason: 'ProductListNextPageRequested',
      );
      emit(state.copyWith(isLoadingMore: false));
    }
  }

  Future<void> _onSearchChanged(
    ProductListSearchChanged event,
    Emitter<ProductListState> emit,
  ) async {
    // Debounce typing to prevent redundant SQLite FTS/LIKE queries per keystroke.
    await Future<void>.delayed(const Duration(milliseconds: 280));
    final updatedFilter = state.filter.copyWith(query: event.query);
    await _reloadFirstPage(updatedFilter, emit);
    if (event.query.trim().isNotEmpty) {
      await _analytics.logSearchProduct(
        query: event.query.trim(),
        resultsCount: state.totalMatchingCount,
      );
    }
  }

  Future<void> _onFilterApplied(
    ProductListFilterApplied event,
    Emitter<ProductListState> emit,
  ) async {
    await _reloadFirstPage(event.filter, emit);
  }

  Future<void> _onFiltersCleared(
    ProductListFiltersCleared event,
    Emitter<ProductListState> emit,
  ) async {
    await _reloadFirstPage(const ProductFilter(), emit);
  }

  Future<void> _reloadFirstPage(
    ProductFilter filter,
    Emitter<ProductListState> emit,
  ) async {
    emit(
      state.copyWith(
        filter: filter,
        status: ProductListStatus.loading,
        isLoadingMore: false,
        errorMessage: () => null,
      ),
    );
    try {
      final result = await _productRepository.fetchProductsPage(
        filter: filter,
        page: 0,
      );
      emit(
        state.copyWith(
          status: ProductListStatus.loaded,
          products: result.items,
          currentPage: 0,
          hasMore: result.hasMore,
          totalMatchingCount: result.totalMatchingCount,
          isLoadingMore: false,
        ),
      );
    } catch (e, st) {
      await _crashReporting.recordError(e, st, reason: 'ReloadFirstPage');
      emit(
        state.copyWith(
          status: ProductListStatus.failure,
          errorMessage: () => appLanguage.strings.couldNotSearchOrFilterProducts(e),
        ),
      );
    }
  }

  Future<void> _onFavoriteToggled(
    ProductListFavoriteToggled event,
    Emitter<ProductListState> emit,
  ) async {
    try {
      final added = await _favoritesRepository.toggleFavorite(event.product.id);
      await _analytics.logAddToFavorites(
        productId: event.product.id,
        productName: event.product.name,
        added: added,
      );
    } catch (e, st) {
      await _crashReporting.recordError(e, st, reason: 'ToggleFavorite');
    }
  }

  void _onFavoritesSynced(
    ProductListFavoritesSynced event,
    Emitter<ProductListState> emit,
  ) {
    if (state.products.isEmpty) return;
    final updated = state.products
        .map(
          (p) => p.copyWith(isFavorite: event.favoriteIds.contains(p.id)),
        )
        .toList(growable: false);
    emit(state.copyWith(products: updated));
  }

  @override
  Future<void> close() async {
    await _favoriteIdsSub?.cancel();
    await super.close();
  }
}
