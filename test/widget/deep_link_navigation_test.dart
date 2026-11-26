import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:iran_shop_hub/core/analytics/analytics_service.dart';
import 'package:iran_shop_hub/core/analytics/crash_reporting_service.dart';
import 'package:iran_shop_hub/core/design_system/app_theme.dart';
import 'package:iran_shop_hub/core/di/service_locator.dart';
import 'package:iran_shop_hub/features/notifications/presentation/pages/diagnostics_page.dart';
import 'package:iran_shop_hub/l10n/app_language.dart';
import 'package:iran_shop_hub/core/router/open_link_destination.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets(
    'diagnostics opens every shortcut from above an existing tab shell',
    (tester) async {
      getIt
        ..registerSingleton<AnalyticsService>(
          FirebaseAnalyticsService(firebaseAvailable: false),
        )
        ..registerSingleton<CrashReportingService>(
          FirebaseCrashReportingService(firebaseAvailable: false),
        );
      addTearDown(getIt.reset);
      GoRoute destination(String path) => GoRoute(
        path: path,
        builder: (_, state) => Scaffold(body: Text(state.uri.path)),
      );
      final router = GoRouter(
        initialLocation: '/products',
        routes: [
          StatefulShellRoute.indexedStack(
            builder: (_, _, shell) => shell,
            branches: [
              for (final path in [
                '/products',
                '/cart',
                '/favorites',
                '/account',
              ])
                StatefulShellBranch(routes: [destination(path)]),
            ],
          ),
          GoRoute(
            path: '/diagnostics',
            builder: (_, _) => const DiagnosticsPage(),
          ),
          destination('/products/:id'),
          destination('/promo/:id'),
          destination('/notifications'),
        ],
      );
      addTearDown(router.dispose);
      await tester.pumpWidget(
        MaterialApp.router(routerConfig: router, theme: AppTheme.light()),
      );
      final strings = appLanguage.strings;
      Future<void> openDiagnostics() async {
        router.go('/products');
        await tester.pumpAndSettle();
        unawaited(router.push<void>('/diagnostics'));
        await tester.pumpAndSettle();
      }

      for (final (label, path) in [
        (strings.cart, '/cart'),
        (strings.favorites, '/favorites'),
        (strings.account, '/account'),
        (strings.product, '/products/42'),
        (strings.festival, '/promo/autumn-festival'),
      ]) {
        await openDiagnostics();
        await tester.tap(find.widgetWithText(ActionChip, label));
        await tester.pumpAndSettle();
        expect(find.text(path), findsOneWidget);
        openLinkDestination(router, path);
        await tester.pumpAndSettle();
        if (path.startsWith('/products/') || path.startsWith('/promo/')) {
          router.pop();
          await tester.pumpAndSettle();
          expect(find.byType(DiagnosticsPage), findsOneWidget);
        } else {
          expect(router.canPop(), isFalse);
        }
        expect(tester.takeException(), isNull);
      }
      for (final (link, path) in [
        ('iranshop://diagnostics', '/diagnostics'),
        ('https://iranshop.hub/notifications', '/notifications'),
        ('iranshop://products', '/products'),
        ('https://iranshop.hub/topic/summer', '/promo/summer'),
      ]) {
        await openDiagnostics();
        await tester.enterText(find.byType(TextField), link);
        await tester.tap(find.text(strings.openLink));
        await tester.pumpAndSettle();
        if (path == '/diagnostics') {
          expect(find.byType(DiagnosticsPage), findsOneWidget);
        } else {
          expect(find.text(path), findsOneWidget);
        }
        expect(tester.takeException(), isNull);
      }
    },
  );
}
