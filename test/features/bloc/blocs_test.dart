import 'package:iran_shop_hub/features/products/domain/usecases/get_product_detail_use_case.dart';
import 'package:iran_shop_hub/features/products/domain/usecases/search_products_use_case.dart';
import 'package:iran_shop_hub/features/products/domain/usecases/get_categories_use_case.dart';
import 'package:iran_shop_hub/features/products/domain/usecases/get_price_bounds_use_case.dart';
import 'package:iran_shop_hub/features/products/domain/usecases/get_catalog_count_use_case.dart';
import 'package:iran_shop_hub/features/products/domain/usecases/watch_favorite_ids_use_case.dart';
import 'package:iran_shop_hub/features/cart/domain/usecases/watch_cart_use_case.dart';
import 'package:iran_shop_hub/features/cart/domain/usecases/add_to_cart_use_case.dart';
import 'package:iran_shop_hub/features/cart/domain/usecases/update_cart_quantity_use_case.dart';
import 'package:iran_shop_hub/features/cart/domain/usecases/remove_from_cart_use_case.dart';
import 'package:iran_shop_hub/features/cart/domain/usecases/clear_cart_use_case.dart';
import 'package:iran_shop_hub/features/auth/domain/usecases/get_demo_credentials_use_case.dart';
import 'package:iran_shop_hub/features/auth/domain/usecases/restore_session_use_case.dart';
import 'package:iran_shop_hub/features/auth/domain/usecases/login_use_case.dart';
import 'package:iran_shop_hub/features/auth/domain/usecases/logout_use_case.dart';

import 'dart:async';

import 'package:iran_shop_hub/features/favorites/domain/usecases/change_product_favorite_use_case.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:iran_shop_hub/core/analytics/analytics_service.dart';
import 'package:iran_shop_hub/core/analytics/crash_reporting_service.dart';
import 'package:iran_shop_hub/features/auth/domain/entities/user_profile.dart';
import 'package:iran_shop_hub/features/auth/domain/repositories/auth_repository.dart';
import 'package:iran_shop_hub/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:iran_shop_hub/features/cart/domain/repositories/cart_repository.dart';
import 'package:iran_shop_hub/features/cart/presentation/bloc/cart_bloc.dart';
import 'package:iran_shop_hub/features/favorites/domain/repositories/favorites_repository.dart';
import 'package:iran_shop_hub/features/products/domain/entities/category_item.dart';
import 'package:iran_shop_hub/features/products/domain/entities/product_detail.dart';
import 'package:iran_shop_hub/features/products/domain/entities/product_filter.dart';
import 'package:iran_shop_hub/features/products/domain/entities/product_image.dart';
import 'package:iran_shop_hub/features/products/domain/entities/product_summary.dart';
import 'package:iran_shop_hub/features/products/domain/repositories/product_repository.dart';
import 'package:iran_shop_hub/features/products/presentation/bloc/product_detail_bloc.dart';
import 'package:iran_shop_hub/features/products/presentation/bloc/product_list_bloc.dart';
import 'package:iran_shop_hub/features/products/presentation/bloc/product_list_event.dart';
import 'package:iran_shop_hub/features/products/presentation/bloc/product_list_state.dart';
import 'package:mocktail/mocktail.dart';

class _MockProductRepo extends Mock implements ProductRepository;

class _MockFavoritesRepo extends Mock implements FavoritesRepository;

class _MockCartRepo extends Mock implements CartRepository;

class _MockAuthRepo extends Mock implements AuthRepository;

class _MockAnalytics extends Mock implements AnalyticsService;

class _MockCrashReporting extends Mock implements CrashReportingService;

void main() {
  late _MockProductRepo productRepo;
  late _MockFavoritesRepo favoritesRepo;
  late _MockCartRepo cartRepo;
  late _MockAuthRepo authRepo;
  late _MockAnalytics analytics;
  late _MockCrashReporting crashReporting;

  final sampleProduct = ProductSummary(
    id: 1,
    name: 'هدفون تست',
    price: 2500000,
    categoryId: 'electronics',
    categoryName: 'کالای دیجیتال',
    stock: 4,
    imageCount: 150,
    createdAt: DateTime(2026, 11, 20),
    isFavorite: false,
  );

  setUpAll(() {
    registerFallbackValue(const ProductFilter());
    registerFallbackValue(StackTrace.current);
  });

  setUp(() {
    productRepo = _MockProductRepo();
    favoritesRepo = _MockFavoritesRepo();
    cartRepo = _MockCartRepo();
    authRepo = _MockAuthRepo();
    analytics = _MockAnalytics();
    crashReporting = _MockCrashReporting();

    when(() => productRepo.watchFavoriteIds())
        .thenAnswer((_) => const Stream.empty());
    when(() => cartRepo.watchCartItems())
        .thenAnswer((_) => Stream.value(const []));
    when(() => analytics.recentEvents).thenReturn(ValueNotifier(const []));
    when(
      () => analytics.logViewProduct(
        productId: any(named: 'productId'),
        productName: any(named: 'productName'),
        category: any(named: 'category'),
        price: any(named: 'price'),
      ),
    ).thenAnswer((_) async {});
    when(
      () => analytics.logSearchProduct(
        query: any(named: 'query'),
        resultsCount: any(named: 'resultsCount'),
      ),
    ).thenAnswer((_) async {});
    when(
      () => analytics.logAddToCart(
        productId: any(named: 'productId'),
        productName: any(named: 'productName'),
        quantity: any(named: 'quantity'),
        price: any(named: 'price'),
      ),
    ).thenAnswer((_) async {});
    when(
      () => analytics.logAuthEvent(
        isLogin: any(named: 'isLogin'),
        userId: any(named: 'userId'),
      ),
    ).thenAnswer((_) async {});
    when(
      () => crashReporting.recordError(
        any(),
        any(),
        reason: any(named: 'reason'),
        fatal: any(named: 'fatal'),
      ),
    ).thenAnswer((_) async {});
  });

  test(
    'favorite changes record the committed result for toggle and removal',
    () async {
      final change = ChangeProductFavoriteUseCase(favoritesRepo, analytics);
      when(() => favoritesRepo.toggleFavorite(1)).thenAnswer((_) async => true);
      when(() => favoritesRepo.removeFavorite(1)).thenAnswer((_) async {});
      when(
        () => analytics.logAddToFavorites(
          productId: 1,
          productName: sampleProduct.name,
          added: any(named: 'added'),
        ),
      ).thenAnswer((_) async {});
      await change.toggle(sampleProduct);
      await change.remove(sampleProduct);
      verifyInOrder([
        () => favoritesRepo.toggleFavorite(1),
        () => analytics.logAddToFavorites(
          productId: 1,
          productName: sampleProduct.name,
          added: true,
        ),
        () => favoritesRepo.removeFavorite(1),
        () => analytics.logAddToFavorites(
          productId: 1,
          productName: sampleProduct.name,
          added: false,
        ),
      ]);
    },
  );

  test(
    'late page from previous filter cannot replace current results',
    () async {
      final bloc = ProductListBloc(
        searchProducts: SearchProductsUseCase(productRepo),
        getCategories: GetCategoriesUseCase(productRepo),
        getPriceBounds: GetPriceBoundsUseCase(productRepo),
        getCatalogCount: GetCatalogCountUseCase(productRepo),
        watchFavoriteIds: WatchFavoriteIdsUseCase(productRepo),
        changeFavorite: ChangeProductFavoriteUseCase(favoritesRepo, analytics),
        analytics: analytics,
        crashReporting: crashReporting,
      );
      addTearDown(bloc.close);
      final pending = Completer<ProductPageResult>();
      final started = Completer<void>();
      const old = ProductFilter(query: 'old');
      const next = ProductFilter(query: 'new');
      when(() => productRepo.fetchProductsPage(filter: old, page: 0))
          .thenAnswer((_) {
            started.complete();
            return pending.future;
          });
      when(() => productRepo.fetchProductsPage(filter: next, page: 0))
          .thenAnswer(
            (_) async => ProductPageResult(
              items: [sampleProduct],
              totalMatchingCount: 1,
              hasMore: false,
            ),
          );
      bloc.add(const ProductListFilterApplied(old));
      await started.future;
      final loaded = bloc.stream.firstWhere(
        (s) => s.status == ProductListStatus.loaded,
      );
      bloc.add(const ProductListFilterApplied(next));
      await loaded;
      pending.complete(
        const ProductPageResult(
          items: [],
          totalMatchingCount: 0,
          hasMore: false,
        ),
      );
      await Future<void>.delayed(Duration.zero);
      expect(bloc.state.filter, next);
      expect(bloc.state.products, [sampleProduct]);
    },
  );

  group('ProductListBloc', () {
    blocTest<ProductListBloc, ProductListState>(
      'loads initial 20-item page and categories on ProductListStarted',
      setUp: () {
        when(() => productRepo.getCategories()).thenAnswer(
          (_) async => const [
            CategoryItem(
              id: 'electronics',
              title: 'کالای دیجیتال',
              iconName: 'devices',
              colorHex: 0xFF0F766E,
            ),
          ],
        );
        when(() => productRepo.getPriceBounds())
            .thenAnswer((_) async => (minPrice: 100000, maxPrice: 10000000));
        when(() => productRepo.getTotalProductCount())
            .thenAnswer((_) async => 10500);
        when(
          () => productRepo.fetchProductsPage(
            filter: any(named: 'filter'),
            page: 0,
          ),
        ).thenAnswer(
          (_) async => ProductPageResult(
            items: [sampleProduct],
            totalMatchingCount: 10500,
            hasMore: true,
          ),
        );
      },
      build: () => ProductListBloc(
        searchProducts: SearchProductsUseCase(productRepo),
        getCategories: GetCategoriesUseCase(productRepo),
        getPriceBounds: GetPriceBoundsUseCase(productRepo),
        getCatalogCount: GetCatalogCountUseCase(productRepo),
        watchFavoriteIds: WatchFavoriteIdsUseCase(productRepo),
        changeFavorite: ChangeProductFavoriteUseCase(favoritesRepo, analytics),
        analytics: analytics,
        crashReporting: crashReporting,
      ),
      act: (bloc) => bloc.add(const ProductListStarted()),
      expect: () => [
        const ProductListState(status: ProductListStatus.loading),
        ProductListState(
          status: ProductListStatus.loaded,
          categories: const [
            CategoryItem(
              id: 'electronics',
              title: 'کالای دیجیتال',
              iconName: 'devices',
              colorHex: 0xFF0F766E,
            ),
          ],
          minBoundPrice: 100000,
          maxBoundPrice: 10000000,
          totalCatalogCount: 10500,
          products: [sampleProduct],
          totalMatchingCount: 10500,
          hasMore: true,
        ),
      ],
    );
  });

  group('ProductDetailBloc', () {
    final images = List.generate(
      140,
      (i) => ProductImage(
        productId: 1,
        index: i,
        angleLabel: 'زاویه $i',
        caption: 'توضیح $i',
        primaryColorHex: 0xFF0F766E,
        accentColorHex: 0xFFF59E0B,
      ),
    );
    final detail = ProductDetail(
      summary: sampleProduct,
      description: 'توضیحات',
      specs: const [ProductSpec(label: 'برند', value: 'نوآور')],
      images: images,
    );

    blocTest<ProductDetailBloc, ProductDetailState>(
      'loads 140 images and logs view_product event',
      setUp: () {
        when(() => productRepo.getProductById(1))
            .thenAnswer((_) async => detail);
      },
      build: () => ProductDetailBloc(
        getProductDetail: GetProductDetailUseCase(productRepo),
        watchFavoriteIds: WatchFavoriteIdsUseCase(productRepo),
        changeFavorite: ChangeProductFavoriteUseCase(favoritesRepo, analytics),
        analytics: analytics,
        crashReporting: crashReporting,
      ),
      act: (bloc) => bloc.add(const ProductDetailRequested(1)),
      expect: () => [
        const ProductDetailState(status: ProductDetailStatus.loading),
        ProductDetailState(status: ProductDetailStatus.loaded, detail: detail),
      ],
      verify: (_) {
        verify(
          () => analytics.logViewProduct(
            productId: 1,
            productName: 'هدفون تست',
            category: 'کالای دیجیتال',
            price: 2500000,
          ),
        ).called(1);
      },
    );
  });

  test('add-to-cart analytics counts only the added units', () async {
    when(() => cartRepo.addToCart(sampleProduct.id)).thenAnswer(
      (_) async => const CartMutationResult(
        status: CartMutationStatus.success,
        newQuantity: 3,
        availableStock: 4,
      ),
    );
    final result = await AddToCartUseCase(cartRepo, analytics)(sampleProduct);
    expect(result.newQuantity, 3);
    verify(
      () => analytics.logAddToCart(
        productId: sampleProduct.id,
        productName: sampleProduct.name,
        quantity: 1,
        price: sampleProduct.price,
      ),
    ).called(1);
  });

  group('CartBloc', () {
    blocTest<CartBloc, CartState>(
      'emits max stock warning when CartRepository rejects exceeding stock',
      setUp: () {
        when(() => cartRepo.addToCart(1)).thenAnswer(
          (_) async => const CartMutationResult(
            status: CartMutationStatus.maxStockReached,
            newQuantity: 4,
            availableStock: 4,
          ),
        );
      },
      build: () => CartBloc(
        watchCart: WatchCartUseCase(cartRepo),
        addToCart: AddToCartUseCase(cartRepo, analytics),
        updateCartQuantity: UpdateCartQuantityUseCase(cartRepo),
        removeFromCart: RemoveFromCartUseCase(cartRepo),
        clearCart: ClearCartUseCase(cartRepo),
        crashReporting: crashReporting,
      ),
      act: (bloc) => bloc.add(CartItemAdded(sampleProduct)),
      expect: () => [
        const CartState(
          feedbackMessage: 'حداکثر موجودی قابل سفارش (۴ عدد) انتخاب شده است.',
          feedbackIsError: true,
          feedbackId: 1,
        ),
      ],
    );
  });

  group('AuthBloc', () {
    final user = UserProfile(
      id: 'u1',
      fullName: 'علی رضایی',
      email: 'ali@iranshop.ir',
      phone: '09120000000',
      tierLabel: 'طلایی',
      memberSince: DateTime(2025),
    );

    blocTest<AuthBloc, AuthState>(
      'authenticates user and logs login analytics',
      setUp: () {
        when(
          () =>
              authRepo.login(email: 'ali@iranshop.ir', password: 'password123'),
        ).thenAnswer((_) async => user);
      },
      build: () => AuthBloc(
        getDemoCredentials: GetDemoCredentialsUseCase(authRepo),
        restoreSession: RestoreSessionUseCase(authRepo),
        login: LoginUseCase(authRepo, analytics),
        logout: LogoutUseCase(authRepo, analytics),
        crashReporting: crashReporting,
      ),
      act: (bloc) => bloc.add(
        const AuthLoginRequested(
          email: 'ali@iranshop.ir',
          password: 'password123',
        ),
      ),
      expect: () => [
        const AuthState(status: AuthStatus.loading),
        AuthState(status: AuthStatus.authenticated, user: user),
      ],
      verify: (_) {
        verify(() => analytics.logAuthEvent(isLogin: true, userId: 'u1'))
            .called(1);
      },
    );
  });
}
