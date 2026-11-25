import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';
import 'package:iran_shop_hub/core/analytics/analytics_service.dart';
import 'package:iran_shop_hub/core/analytics/crash_reporting_service.dart';
import 'package:iran_shop_hub/core/database/app_database.dart';
import 'package:iran_shop_hub/core/database/catalog_seeder.dart';
import 'package:iran_shop_hub/core/deep_link/deep_link_service.dart';
import 'package:iran_shop_hub/features/auth/data/repositories/local_auth_repository.dart';
import 'package:iran_shop_hub/features/auth/domain/repositories/auth_repository.dart';
import 'package:iran_shop_hub/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:iran_shop_hub/features/cart/data/repositories/drift_cart_repository.dart';
import 'package:iran_shop_hub/features/cart/domain/repositories/cart_repository.dart';
import 'package:iran_shop_hub/features/cart/presentation/bloc/cart_bloc.dart';
import 'package:iran_shop_hub/features/favorites/data/repositories/drift_favorites_repository.dart';
import 'package:iran_shop_hub/features/favorites/domain/repositories/favorites_repository.dart';
import 'package:iran_shop_hub/features/favorites/presentation/bloc/favorites_cubit.dart';
import 'package:iran_shop_hub/features/notifications/data/repositories/drift_notifications_repository.dart';
import 'package:iran_shop_hub/features/notifications/data/services/push_notification_service.dart';
import 'package:iran_shop_hub/features/notifications/domain/repositories/notifications_repository.dart';
import 'package:iran_shop_hub/features/notifications/presentation/bloc/notifications_bloc.dart';
import 'package:iran_shop_hub/features/products/data/repositories/drift_product_repository.dart';
import 'package:iran_shop_hub/features/products/domain/repositories/product_repository.dart';
import 'package:iran_shop_hub/features/products/presentation/bloc/product_detail_bloc.dart';
import 'package:iran_shop_hub/features/products/presentation/bloc/product_list_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

final GetIt getIt = GetIt.instance;

Future<void> configureDependencies({
  required bool firebaseAvailable,
  AppDatabase? customDatabase,
}) async {
  await getIt.reset();

  final prefs = await SharedPreferences.getInstance();
  final db = customDatabase ?? AppDatabase();

  getIt
    ..registerSingleton<AppDatabase>(db)
    ..registerSingleton<CatalogSeeder>(CatalogSeeder(db))
    ..registerSingleton<AnalyticsService>(
      FirebaseAnalyticsService(firebaseAvailable: firebaseAvailable),
    )
    ..registerSingleton<CrashReportingService>(
      FirebaseCrashReportingService(firebaseAvailable: firebaseAvailable),
    )
    ..registerSingleton<DeepLinkService>(DeepLinkService())
    ..registerLazySingleton<ProductRepository>(
      () => DriftProductRepository(getIt<AppDatabase>()),
    )
    ..registerLazySingleton<FavoritesRepository>(
      () => DriftFavoritesRepository(getIt<AppDatabase>()),
    )
    ..registerLazySingleton<CartRepository>(
      () => DriftCartRepository(getIt<AppDatabase>()),
    )
    ..registerLazySingleton<AuthRepository>(
      () => LocalAuthRepository(
        secureStorage: const FlutterSecureStorage(),
        prefs: prefs,
      ),
    )
    ..registerLazySingleton<NotificationsRepository>(
      () => DriftNotificationsRepository(getIt<AppDatabase>()),
    )
    ..registerSingleton<PushNotificationService>(
      PushNotificationService(
        repository: getIt<NotificationsRepository>(),
        analytics: getIt<AnalyticsService>(),
        firebaseAvailable: firebaseAvailable,
      ),
    )
    ..registerFactory<ProductListBloc>(
      () => ProductListBloc(
        productRepository: getIt<ProductRepository>(),
        favoritesRepository: getIt<FavoritesRepository>(),
        analytics: getIt<AnalyticsService>(),
        crashReporting: getIt<CrashReportingService>(),
      ),
    )
    ..registerFactory<ProductDetailBloc>(
      () => ProductDetailBloc(
        productRepository: getIt<ProductRepository>(),
        favoritesRepository: getIt<FavoritesRepository>(),
        analytics: getIt<AnalyticsService>(),
        crashReporting: getIt<CrashReportingService>(),
      ),
    )
    ..registerFactory<FavoritesCubit>(
      () => FavoritesCubit(
        repository: getIt<FavoritesRepository>(),
        analytics: getIt<AnalyticsService>(),
      ),
    )
    ..registerFactory<CartBloc>(
      () => CartBloc(
        repository: getIt<CartRepository>(),
        analytics: getIt<AnalyticsService>(),
        crashReporting: getIt<CrashReportingService>(),
      ),
    )
    ..registerFactory<AuthBloc>(
      () => AuthBloc(
        repository: getIt<AuthRepository>(),
        analytics: getIt<AnalyticsService>(),
        crashReporting: getIt<CrashReportingService>(),
      ),
    )
    ..registerFactory<NotificationsBloc>(
      () => NotificationsBloc(
        repository: getIt<NotificationsRepository>(),
        pushService: getIt<PushNotificationService>(),
      ),
    );
}
