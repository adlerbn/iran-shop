// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:flutter_secure_storage/flutter_secure_storage.dart' as _i558;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:iran_shop_hub/core/analytics/analytics_service.dart' as _i643;
import 'package:iran_shop_hub/core/analytics/crash_reporting_service.dart'
    as _i594;
import 'package:iran_shop_hub/core/analytics/firebase_analytics_service.dart'
    as _i527;
import 'package:iran_shop_hub/core/analytics/firebase_crash_reporting_service.dart'
    as _i729;
import 'package:iran_shop_hub/core/database/app_database.dart' as _i739;
import 'package:iran_shop_hub/core/database/catalog_seeder.dart' as _i652;
import 'package:iran_shop_hub/core/deep_link/deep_link_service.dart' as _i492;
import 'package:iran_shop_hub/core/di/service_locator.dart' as _i933;
import 'package:iran_shop_hub/features/auth/domain/repositories/auth_repository.dart'
    as _i245;
import 'package:iran_shop_hub/features/auth/domain/usecases/get_demo_credentials_use_case.dart'
    as _i39;
import 'package:iran_shop_hub/features/auth/domain/usecases/login_use_case.dart'
    as _i371;
import 'package:iran_shop_hub/features/auth/domain/usecases/logout_use_case.dart'
    as _i185;
import 'package:iran_shop_hub/features/auth/domain/usecases/restore_session_use_case.dart'
    as _i862;
import 'package:iran_shop_hub/features/auth/presentation/bloc/auth_bloc.dart'
    as _i607;
import 'package:iran_shop_hub/features/cart/data/repositories/drift_cart_repository.dart'
    as _i1066;
import 'package:iran_shop_hub/features/cart/domain/repositories/cart_repository.dart'
    as _i78;
import 'package:iran_shop_hub/features/cart/domain/usecases/add_to_cart_use_case.dart'
    as _i951;
import 'package:iran_shop_hub/features/cart/domain/usecases/clear_cart_use_case.dart'
    as _i896;
import 'package:iran_shop_hub/features/cart/domain/usecases/remove_from_cart_use_case.dart'
    as _i662;
import 'package:iran_shop_hub/features/cart/domain/usecases/update_cart_quantity_use_case.dart'
    as _i390;
import 'package:iran_shop_hub/features/cart/domain/usecases/watch_cart_use_case.dart'
    as _i152;
import 'package:iran_shop_hub/features/cart/presentation/bloc/cart_bloc.dart'
    as _i56;
import 'package:iran_shop_hub/features/favorites/data/repositories/drift_favorites_repository.dart'
    as _i31;
import 'package:iran_shop_hub/features/favorites/domain/repositories/favorites_repository.dart'
    as _i462;
import 'package:iran_shop_hub/features/favorites/domain/usecases/change_product_favorite_use_case.dart'
    as _i241;
import 'package:iran_shop_hub/features/favorites/domain/usecases/watch_favorites_use_case.dart'
    as _i925;
import 'package:iran_shop_hub/features/favorites/presentation/bloc/favorites_cubit.dart'
    as _i258;
import 'package:iran_shop_hub/features/notifications/data/repositories/drift_notifications_repository.dart'
    as _i973;
import 'package:iran_shop_hub/features/notifications/data/services/push_notification_service.dart'
    as _i69;
import 'package:iran_shop_hub/features/notifications/domain/repositories/notifications_repository.dart'
    as _i280;
import 'package:iran_shop_hub/features/notifications/domain/services/notification_service.dart'
    as _i484;
import 'package:iran_shop_hub/features/notifications/domain/usecases/mark_all_notifications_read_use_case.dart'
    as _i285;
import 'package:iran_shop_hub/features/notifications/domain/usecases/open_notification_use_case.dart'
    as _i7;
import 'package:iran_shop_hub/features/notifications/domain/usecases/receive_notification_use_case.dart'
    as _i205;
import 'package:iran_shop_hub/features/notifications/domain/usecases/watch_notifications_use_case.dart'
    as _i751;
import 'package:iran_shop_hub/features/notifications/presentation/bloc/notifications_bloc.dart'
    as _i383;
import 'package:iran_shop_hub/features/products/data/repositories/drift_product_repository.dart'
    as _i530;
import 'package:iran_shop_hub/features/products/domain/repositories/product_repository.dart'
    as _i582;
import 'package:iran_shop_hub/features/products/domain/usecases/get_catalog_count_use_case.dart'
    as _i1055;
import 'package:iran_shop_hub/features/products/domain/usecases/get_categories_use_case.dart'
    as _i1;
import 'package:iran_shop_hub/features/products/domain/usecases/get_price_bounds_use_case.dart'
    as _i425;
import 'package:iran_shop_hub/features/products/domain/usecases/get_product_detail_use_case.dart'
    as _i792;
import 'package:iran_shop_hub/features/products/domain/usecases/search_products_use_case.dart'
    as _i257;
import 'package:iran_shop_hub/features/products/domain/usecases/watch_favorite_ids_use_case.dart'
    as _i105;
import 'package:iran_shop_hub/features/products/presentation/bloc/product_detail_bloc.dart'
    as _i104;
import 'package:iran_shop_hub/features/products/presentation/bloc/product_list_bloc.dart'
    as _i644;
import 'package:shared_preferences/shared_preferences.dart' as _i460;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final platformModule = _$PlatformModule();
    await gh.factoryAsync<_i460.SharedPreferences>(
      () => platformModule.preferences,
      preResolve: true,
    );
    gh.factory<_i558.FlutterSecureStorage>(() => platformModule.secureStorage);
    gh.singleton<_i492.DeepLinkService>(() => platformModule.deepLinks);
    gh.singleton<_i643.AnalyticsService>(
      () => _i527.FirebaseAnalyticsService(firebaseAvailable: gh<bool>()),
    );
    gh.singleton<_i594.CrashReportingService>(
      () => _i729.FirebaseCrashReportingService(firebaseAvailable: gh<bool>()),
    );
    gh.lazySingleton<_i245.AuthRepository>(
      () => platformModule.authRepository(
        gh<_i558.FlutterSecureStorage>(),
        gh<_i460.SharedPreferences>(),
      ),
    );
    gh.singleton<_i652.CatalogSeeder>(
      () => _i652.CatalogSeeder(gh<_i739.AppDatabase>()),
    );
    gh.lazySingleton<_i462.FavoritesRepository>(
      () => _i31.DriftFavoritesRepository(gh<_i739.AppDatabase>()),
    );
    gh.factory<_i39.GetDemoCredentialsUseCase>(
      () => _i39.GetDemoCredentialsUseCase(gh<_i245.AuthRepository>()),
    );
    gh.factory<_i862.RestoreSessionUseCase>(
      () => _i862.RestoreSessionUseCase(gh<_i245.AuthRepository>()),
    );
    gh.lazySingleton<_i582.ProductRepository>(
      () => _i530.DriftProductRepository(gh<_i739.AppDatabase>()),
    );
    gh.factory<_i925.WatchFavoritesUseCase>(
      () => _i925.WatchFavoritesUseCase(gh<_i462.FavoritesRepository>()),
    );
    gh.lazySingleton<_i280.NotificationsRepository>(
      () => _i973.DriftNotificationsRepository(gh<_i739.AppDatabase>()),
    );
    gh.lazySingleton<_i78.CartRepository>(
      () => _i1066.DriftCartRepository(gh<_i739.AppDatabase>()),
    );
    gh.factory<_i285.MarkAllNotificationsReadUseCase>(
      () => _i285.MarkAllNotificationsReadUseCase(
        gh<_i280.NotificationsRepository>(),
      ),
    );
    gh.factory<_i751.WatchNotificationsUseCase>(
      () =>
          _i751.WatchNotificationsUseCase(gh<_i280.NotificationsRepository>()),
    );
    gh.factory<_i1055.GetCatalogCountUseCase>(
      () => _i1055.GetCatalogCountUseCase(gh<_i582.ProductRepository>()),
    );
    gh.factory<_i1.GetCategoriesUseCase>(
      () => _i1.GetCategoriesUseCase(gh<_i582.ProductRepository>()),
    );
    gh.factory<_i425.GetPriceBoundsUseCase>(
      () => _i425.GetPriceBoundsUseCase(gh<_i582.ProductRepository>()),
    );
    gh.factory<_i792.GetProductDetailUseCase>(
      () => _i792.GetProductDetailUseCase(gh<_i582.ProductRepository>()),
    );
    gh.factory<_i257.SearchProductsUseCase>(
      () => _i257.SearchProductsUseCase(gh<_i582.ProductRepository>()),
    );
    gh.factory<_i105.WatchFavoriteIdsUseCase>(
      () => _i105.WatchFavoriteIdsUseCase(gh<_i582.ProductRepository>()),
    );
    gh.factory<_i371.LoginUseCase>(
      () => _i371.LoginUseCase(
        gh<_i245.AuthRepository>(),
        gh<_i643.AnalyticsService>(),
      ),
    );
    gh.factory<_i185.LogoutUseCase>(
      () => _i185.LogoutUseCase(
        gh<_i245.AuthRepository>(),
        gh<_i643.AnalyticsService>(),
      ),
    );
    gh.factory<_i951.AddToCartUseCase>(
      () => _i951.AddToCartUseCase(
        gh<_i78.CartRepository>(),
        gh<_i643.AnalyticsService>(),
      ),
    );
    gh.factory<_i896.ClearCartUseCase>(
      () => _i896.ClearCartUseCase(gh<_i78.CartRepository>()),
    );
    gh.factory<_i662.RemoveFromCartUseCase>(
      () => _i662.RemoveFromCartUseCase(gh<_i78.CartRepository>()),
    );
    gh.factory<_i390.UpdateCartQuantityUseCase>(
      () => _i390.UpdateCartQuantityUseCase(gh<_i78.CartRepository>()),
    );
    gh.factory<_i152.WatchCartUseCase>(
      () => _i152.WatchCartUseCase(gh<_i78.CartRepository>()),
    );
    gh.factory<_i241.ChangeProductFavoriteUseCase>(
      () => _i241.ChangeProductFavoriteUseCase(
        gh<_i462.FavoritesRepository>(),
        gh<_i643.AnalyticsService>(),
      ),
    );
    gh.singleton<_i484.NotificationService>(
      () => _i69.PushNotificationService(
        repository: gh<_i280.NotificationsRepository>(),
        analytics: gh<_i643.AnalyticsService>(),
        firebaseAvailable: gh<bool>(),
      ),
    );
    gh.factory<_i104.ProductDetailBloc>(
      () => _i104.ProductDetailBloc(
        getProductDetail: gh<_i792.GetProductDetailUseCase>(),
        watchFavoriteIds: gh<_i105.WatchFavoriteIdsUseCase>(),
        changeFavorite: gh<_i241.ChangeProductFavoriteUseCase>(),
        analytics: gh<_i643.AnalyticsService>(),
        crashReporting: gh<_i594.CrashReportingService>(),
      ),
    );
    gh.factory<_i7.OpenNotificationUseCase>(
      () => _i7.OpenNotificationUseCase(gh<_i484.NotificationService>()),
    );
    gh.factory<_i205.ReceiveNotificationUseCase>(
      () => _i205.ReceiveNotificationUseCase(gh<_i484.NotificationService>()),
    );
    gh.factory<_i56.CartBloc>(
      () => _i56.CartBloc(
        watchCart: gh<_i152.WatchCartUseCase>(),
        addToCart: gh<_i951.AddToCartUseCase>(),
        updateCartQuantity: gh<_i390.UpdateCartQuantityUseCase>(),
        removeFromCart: gh<_i662.RemoveFromCartUseCase>(),
        clearCart: gh<_i896.ClearCartUseCase>(),
        crashReporting: gh<_i594.CrashReportingService>(),
      ),
    );
    gh.factory<_i258.FavoritesCubit>(
      () => _i258.FavoritesCubit(
        watchFavorites: gh<_i925.WatchFavoritesUseCase>(),
        changeFavorite: gh<_i241.ChangeProductFavoriteUseCase>(),
      ),
    );
    gh.factory<_i644.ProductListBloc>(
      () => _i644.ProductListBloc(
        searchProducts: gh<_i257.SearchProductsUseCase>(),
        getCategories: gh<_i1.GetCategoriesUseCase>(),
        getPriceBounds: gh<_i425.GetPriceBoundsUseCase>(),
        getCatalogCount: gh<_i1055.GetCatalogCountUseCase>(),
        watchFavoriteIds: gh<_i105.WatchFavoriteIdsUseCase>(),
        changeFavorite: gh<_i241.ChangeProductFavoriteUseCase>(),
        analytics: gh<_i643.AnalyticsService>(),
        crashReporting: gh<_i594.CrashReportingService>(),
      ),
    );
    gh.factory<_i607.AuthBloc>(
      () => _i607.AuthBloc(
        getDemoCredentials: gh<_i39.GetDemoCredentialsUseCase>(),
        restoreSession: gh<_i862.RestoreSessionUseCase>(),
        login: gh<_i371.LoginUseCase>(),
        logout: gh<_i185.LogoutUseCase>(),
        crashReporting: gh<_i594.CrashReportingService>(),
      ),
    );
    gh.factory<_i383.NotificationsBloc>(
      () => _i383.NotificationsBloc(
        watchNotifications: gh<_i751.WatchNotificationsUseCase>(),
        markAllNotificationsRead: gh<_i285.MarkAllNotificationsReadUseCase>(),
        openNotification: gh<_i7.OpenNotificationUseCase>(),
        receiveNotification: gh<_i205.ReceiveNotificationUseCase>(),
      ),
    );
    return this;
  }
}

class _$PlatformModule extends _i933.PlatformModule {}
