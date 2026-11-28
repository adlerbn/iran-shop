import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:iran_shop_hub/features/notifications/data/services/handle_background_message.dart';
import 'package:iran_shop_hub/core/design_system/product_image_sizes.dart';
import 'package:iran_shop_hub/l10n/app_language.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:iran_shop_hub/app.dart';
import 'package:iran_shop_hub/core/analytics/crash_reporting_service.dart';
import 'package:iran_shop_hub/core/database/catalog_seeder.dart';
import 'package:iran_shop_hub/core/deep_link/deep_link_service.dart';
import 'package:iran_shop_hub/core/di/service_locator.dart';
import 'package:iran_shop_hub/features/notifications/domain/services/notification_service.dart';
import 'package:material_ui/material_ui.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Bound the Flutter image cache to prevent OOM when browsing 100-300 image galleries.
  PaintingBinding.instance.imageCache
    ..maximumSize = ProductImageSizes.cacheEntries
    ..maximumSizeBytes = ProductImageSizes.cacheBytes;

  var firebaseAvailable = false;
  try {
    await Firebase.initializeApp();
    FirebaseMessaging.onBackgroundMessage(handleBackgroundMessage);
    firebaseAvailable = true;
  } catch (e) {
    debugPrint(
      'Firebase not configured with live console credentials; using safe local fallback: $e',
    );
  }

  await configureDependencies(firebaseAvailable: firebaseAvailable);

  appLanguage.restore(getIt<SharedPreferences>());
  getIt<CrashReportingService>().installGlobalHandlers();

  // Seed 10,500 products in a background isolate if database is empty.
  await getIt<CatalogSeeder>().seedIfNeeded();

  final notificationRoute = await getIt<NotificationService>().initialize();

  final initialRoute =
      notificationRoute ?? await getIt<DeepLinkService>().getInitialRoute();

  runApp(IranShopHubApp(initialRoute: initialRoute));
}
