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
import 'package:iran_shop_hub/features/auth/presentation/bloc/auth_bloc.dart'
    as _i607;
import 'package:iran_shop_hub/features/cart/data/repositories/drift_cart_repository.dart'
    as _i1066;
import 'package:iran_shop_hub/features/cart/domain/repositories/cart_repository.dart'
    as _i78;
import 'package:iran_shop_hub/features/cart/presentation/bloc/cart_bloc.dart'
    as _i56;
import 'package:iran_shop_hub/features/favorites/data/repositories/drift_favorites_repository.dart'
    as _i31;
import 'package:iran_shop_hub/features/favorites/domain/repositories/favorites_repository.dart'
    as _i462;
import 'package:iran_shop_hub/features/favorites/domain/usecases/change_product_favorite.dart'
    as _i417;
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
import 'package:iran_shop_hub/features/notifications/presentation/bloc/notifications_bloc.dart'
    as _i383;
import 'package:iran_shop_hub/features/products/data/repositories/drift_product_repository.dart'
    as _i530;
import 'package:iran_shop_hub/features/products/domain/repositories/product_repository.dart'
    as _i582;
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
    gh.factory<_i607.AuthBloc>(
      () => _i607.AuthBloc(
        repository: gh<_i245.AuthRepository>(),
        analytics: gh<_i643.AnalyticsService>(),
        crashReporting: gh<_i594.CrashReportingService>(),
      ),
    );
    gh.lazySingleton<_i462.FavoritesRepository>(
      () => _i31.DriftFavoritesRepository(gh<_i739.AppDatabase>()),
    );
    gh.lazySingleton<_i582.ProductRepository>(
      () => _i530.DriftProductRepository(gh<_i739.AppDatabase>()),
    );
    gh.lazySingleton<_i280.NotificationsRepository>(
      () => _i973.DriftNotificationsRepository(gh<_i739.AppDatabase>()),
    );
    gh.lazySingleton<_i78.CartRepository>(
      () => _i1066.DriftCartRepository(gh<_i739.AppDatabase>()),
    );
    gh.factory<_i417.ChangeProductFavorite>(
      () => _i417.ChangeProductFavorite(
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
    gh.factory<_i383.NotificationsBloc>(
      () => _i383.NotificationsBloc(
        repository: gh<_i280.NotificationsRepository>(),
        pushService: gh<_i484.NotificationService>(),
      ),
    );
    gh.factory<_i56.CartBloc>(
      () => _i56.CartBloc(
        repository: gh<_i78.CartRepository>(),
        analytics: gh<_i643.AnalyticsService>(),
        crashReporting: gh<_i594.CrashReportingService>(),
      ),
    );
    gh.factory<_i104.ProductDetailBloc>(
      () => _i104.ProductDetailBloc(
        productRepository: gh<_i582.ProductRepository>(),
        changeFavorite: gh<_i417.ChangeProductFavorite>(),
        analytics: gh<_i643.AnalyticsService>(),
        crashReporting: gh<_i594.CrashReportingService>(),
      ),
    );
    gh.factory<_i644.ProductListBloc>(
      () => _i644.ProductListBloc(
        productRepository: gh<_i582.ProductRepository>(),
        changeFavorite: gh<_i417.ChangeProductFavorite>(),
        analytics: gh<_i643.AnalyticsService>(),
        crashReporting: gh<_i594.CrashReportingService>(),
      ),
    );
    gh.factory<_i258.FavoritesCubit>(
      () => _i258.FavoritesCubit(
        repository: gh<_i462.FavoritesRepository>(),
        changeFavorite: gh<_i417.ChangeProductFavorite>(),
      ),
    );
    return this;
  }
}

class _$PlatformModule extends _i933.PlatformModule {}
