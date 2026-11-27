import 'package:iran_shop_hub/features/cart/domain/usecases/watch_cart_use_case.dart';
import 'package:iran_shop_hub/features/cart/domain/usecases/add_to_cart_use_case.dart';
import 'package:iran_shop_hub/features/cart/domain/usecases/update_cart_quantity_use_case.dart';
import 'package:iran_shop_hub/features/cart/domain/usecases/remove_from_cart_use_case.dart';
import 'package:iran_shop_hub/features/cart/domain/usecases/clear_cart_use_case.dart';
import 'package:tabler_icons_next/tabler_icons_next.dart' as tabler;
import 'package:cupertino_ui/cupertino_ui.dart'
    show GlobalCupertinoLocalizations;
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:iran_shop_hub/l10n/app_localizations.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:iran_shop_hub/core/analytics/analytics_service.dart';
import 'package:iran_shop_hub/core/analytics/crash_reporting_service.dart';
import 'package:iran_shop_hub/core/design_system/app_theme.dart';
import 'package:iran_shop_hub/features/cart/domain/entities/cart_item.dart';
import 'package:iran_shop_hub/features/cart/domain/repositories/cart_repository.dart';
import 'package:iran_shop_hub/features/cart/presentation/bloc/cart_bloc.dart';
import 'package:iran_shop_hub/features/cart/presentation/pages/cart_page.dart';
import 'package:iran_shop_hub/features/products/domain/entities/product_summary.dart';
import 'package:iran_shop_hub/features/products/presentation/widgets/product_card.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';

class _MockCartRepo extends Mock implements CartRepository;

class _MockAnalytics extends Mock implements AnalyticsService;

class _MockCrashReporting extends Mock implements CrashReportingService;

void main() {
  late _MockCartRepo cartRepo;
  late _MockAnalytics analytics;
  late _MockCrashReporting crashReporting;

  final product = ProductSummary(
    id: 10,
    name: 'ساعت هوشمند AMOLED پارس‌تک',
    price: 4500000,
    categoryId: 'electronics',
    categoryName: 'کالای دیجیتال',
    stock: 3,
    imageCount: 185,
    createdAt: DateTime(2026, 11, 20),
    isFavorite: false,
  );

  setUp(() {
    cartRepo = _MockCartRepo();
    analytics = _MockAnalytics();
    crashReporting = _MockCrashReporting();

    when(() => cartRepo.watchCartItems()).thenAnswer(
      (_) => Stream.value([CartItem(product: product, quantity: 2)]),
    );
  });

  testWidgets(
    'ProductCard renders summary info and triggers favorite callback',
    timeout: const Timeout(Duration(seconds: 10)),
    (tester) async {
      var favTapped = false;

      await tester.pumpWidget(
        BlocProvider(
          create: (_) => CartBloc(
            watchCart: WatchCartUseCase(cartRepo),
            addToCart: AddToCartUseCase(cartRepo),
            updateCartQuantity: UpdateCartQuantityUseCase(cartRepo),
            removeFromCart: RemoveFromCartUseCase(cartRepo),
            clearCart: ClearCartUseCase(cartRepo),
            analytics: analytics,
            crashReporting: crashReporting,
          )..add(const CartStarted()),
          child: MaterialApp(
            locale: const Locale('fa'),
            supportedLocales: AppLocalizations.supportedLocales,
            localizationsDelegates: const [
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            theme: AppTheme.light(),
            home: Scaffold(
              body: SizedBox(
                width: 220,
                height: 300,
                child: ProductCard(
                  product: product,
                  onTap: () {},
                  onToggleFavorite: () => favTapped = true,
                ),
              ),
            ),
          ),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 50));

      expect(find.text('ساعت هوشمند AMOLED پارس‌تک'), findsOneWidget);
      expect(find.text('کالای دیجیتال'), findsOneWidget);
      expect(find.text('تنها ۳ عدد'), findsOneWidget);
      expect(find.text('۱۸۵'), findsOneWidget);

      await tester.tap(find.byType(tabler.Heart));
      expect(favTapped, isTrue);
    },
  );

  testWidgets(
    'CartPage displays items, total count, and final calculated price',
    timeout: const Timeout(Duration(seconds: 10)),
    (tester) async {
      await tester.pumpWidget(
        BlocProvider(
          create: (_) => CartBloc(
            watchCart: WatchCartUseCase(cartRepo),
            addToCart: AddToCartUseCase(cartRepo),
            updateCartQuantity: UpdateCartQuantityUseCase(cartRepo),
            removeFromCart: RemoveFromCartUseCase(cartRepo),
            clearCart: ClearCartUseCase(cartRepo),
            analytics: analytics,
            crashReporting: crashReporting,
          )..add(const CartStarted()),
          child: MaterialApp(
            locale: const Locale('fa'),
            supportedLocales: AppLocalizations.supportedLocales,
            localizationsDelegates: const [
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            theme: AppTheme.light(),
            home: const CartPage(),
          ),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 50));

      expect(find.text('ساعت هوشمند AMOLED پارس‌تک'), findsOneWidget);
      expect(find.text('۲ عدد'), findsOneWidget);
      expect(find.bySemanticsLabel('۹٬۰۰۰٬۰۰۰ تومان'), findsWidgets);
    },
  );
}
