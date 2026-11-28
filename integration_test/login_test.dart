import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:iran_shop_hub/features/auth/domain/repositories/auth_repository.dart';
import 'package:iran_shop_hub/features/auth/data/repositories/local_auth_repository.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:iran_shop_hub/app.dart';
import 'package:iran_shop_hub/core/database/app_database.dart';
import 'package:iran_shop_hub/core/di/service_locator.dart';
import 'package:iran_shop_hub/features/auth/presentation/pages/login_page.dart';
import 'package:iran_shop_hub/l10n/app_language.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  testWidgets(
    'rejects invalid credentials then opens account after a valid retry',
    (tester) async {
      await configureDependencies(
        firebaseAvailable: false,
        customDatabase: AppDatabase(NativeDatabase.memory()),
      );
      await getIt.unregister<AuthRepository>();
      final auth = LocalAuthRepository(
        secureStorage: getIt<FlutterSecureStorage>(),
        prefs: getIt<SharedPreferences>(),
        sessionKey: 'integration-test-login',
      );
      await auth.logout();
      addTearDown(auth.logout);
      getIt.registerSingleton<AuthRepository>(auth);
      await tester.pumpWidget(const IranShopHubApp(initialRoute: '/account'));
      await tester.pumpAndSettle();
      final open = find.byWidgetPredicate((widget) => widget is FilledButton);
      await tester.ensureVisible(open);
      await tester.tap(open);
      await tester.pumpAndSettle();
      final submit = find.text(appLanguage.strings.signIn);
      final password = find.byType(TextFormField).last;
      await tester.enterText(password, 'wrong-password');
      await tester.ensureVisible(submit);
      await tester.tap(submit);
      await tester.pumpAndSettle();
      expect(find.text(appLanguage.strings.invalidCredentials), findsOneWidget);
      await tester.enterText(password, 'password123');
      await tester.ensureVisible(submit);
      await tester.tap(submit);
      await tester.pumpAndSettle();
      expect(find.byType(LoginPage), findsNothing);
      expect(find.text('ali@iranshop.ir'), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );
}
