import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'package:iran_shop_hub/core/database/app_database.dart';
import 'package:iran_shop_hub/core/di/service_locator.config.dart';
import 'package:iran_shop_hub/core/deep_link/deep_link_service.dart';
import 'package:iran_shop_hub/features/auth/data/repositories/local_auth_repository.dart';
import 'package:iran_shop_hub/features/auth/domain/repositories/auth_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';

final GetIt getIt = GetIt.instance;

@module
abstract class PlatformModule {
  @singleton
  DeepLinkService get deepLinks => DeepLinkService();

  @lazySingleton
  AuthRepository authRepository(
    FlutterSecureStorage storage,
    SharedPreferences preferences,
  ) => LocalAuthRepository(secureStorage: storage, prefs: preferences);

  @preResolve
  Future<SharedPreferences> get preferences => SharedPreferences.getInstance();

  FlutterSecureStorage get secureStorage => const FlutterSecureStorage();
}

@InjectableInit(ignoreUnregisteredTypes: [AppDatabase, bool])
Future<void> configureDependencies({
  required bool firebaseAvailable,
  AppDatabase? customDatabase,
}) async {
  await getIt.reset();
  getIt
    ..registerSingleton<AppDatabase>(customDatabase ?? AppDatabase())
    ..registerSingleton<bool>(firebaseAvailable);
  await getIt.init();
}
