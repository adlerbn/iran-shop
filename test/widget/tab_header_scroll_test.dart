import 'package:iran_shop_hub/features/favorites/presentation/bloc/favorites_cubit.dart';
import 'package:iran_shop_hub/features/favorites/presentation/pages/favorites_page.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:cupertino_ui/cupertino_ui.dart'
    show GlobalCupertinoLocalizations;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:iran_shop_hub/core/design_system/app_theme.dart';
import 'package:iran_shop_hub/features/cart/presentation/bloc/cart_bloc.dart';
import 'package:iran_shop_hub/features/notifications/presentation/bloc/notifications_bloc.dart';
import 'package:iran_shop_hub/features/products/domain/entities/product_summary.dart';
import 'package:iran_shop_hub/features/products/presentation/bloc/product_list_bloc.dart';
import 'package:iran_shop_hub/features/products/presentation/bloc/product_list_event.dart';
import 'package:iran_shop_hub/features/products/presentation/bloc/product_list_state.dart';
import 'package:iran_shop_hub/features/products/presentation/pages/products_home_page.dart';
import 'package:iran_shop_hub/l10n/app_localizations.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:iran_shop_hub/core/design_system/widgets/tab_header.dart';
import 'package:iran_shop_hub/features/auth/presentation/pages/account_page.dart';
import 'package:iran_shop_hub/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:iran_shop_hub/features/cart/presentation/pages/cart_page.dart';
import 'package:iran_shop_hub/features/cart/domain/entities/cart_item.dart';

class _Auth extends MockBloc<AuthEvent, AuthState> implements AuthBloc;

class _List extends MockBloc<ProductListEvent, ProductListState>
    implements ProductListBloc;

class _Cart extends MockBloc<CartEvent, CartState> implements CartBloc;

class _Favorites extends MockCubit<FavoritesState> implements FavoritesCubit;

class _Notifications extends MockBloc<NotificationsEvent, NotificationsState>
    implements NotificationsBloc;

void main() {
  for (final screen in const [
    ProductsHomePage(),
    FavoritesPage(),
    CartPage(),
    AccountPage(),
  ]) {
    testWidgets(
      '${screen.runtimeType} hides and restores its header on scroll',
      (tester) async {
        await tester.binding.setSurfaceSize(const Size(390, 460));
        addTearDown(() => tester.binding.setSurfaceSize(null));
        final products = List.generate(
          18,
          (i) => ProductSummary(
            id: i + 1,
            name: 'محصول',
            price: 500,
            stock: 2,
            imageCount: 100,
            categoryId: 'mobile',
            categoryName: 'موبایل',
            createdAt: DateTime(2026),
            isFavorite: true,
          ),
        );
        final list = _List();
        final cart = _Cart();
        final favorites = _Favorites();
        final auth = _Auth();
        final notifications = _Notifications();
        when(() => list.state).thenReturn(
          ProductListState(
            status: ProductListStatus.loaded,
            products: products,
          ),
        );
        when(() => cart.state).thenReturn(
          CartState(
            isLoading: false,
            items: [
              for (final product in products)
                CartItem(product: product, quantity: 1),
            ],
          ),
        );
        when(() => favorites.state)
            .thenReturn(FavoritesState(isLoading: false, items: products));
        when(() => auth.state)
            .thenReturn(const AuthState(status: AuthStatus.unauthenticated));
        when(() => notifications.state).thenReturn(const NotificationsState());
        await tester.pumpWidget(
          MultiBlocProvider(
            providers: [
              BlocProvider<AuthBloc>.value(value: auth),
              BlocProvider<ProductListBloc>.value(value: list),
              BlocProvider<FavoritesCubit>.value(value: favorites),
              BlocProvider<CartBloc>.value(value: cart),
              BlocProvider<NotificationsBloc>.value(value: notifications),
            ],
            child: MaterialApp(
              theme: AppTheme.light(),
              locale: const Locale('fa'),
              supportedLocales: AppLocalizations.supportedLocales,
              localizationsDelegates: const [
                AppLocalizations.delegate,
                GlobalMaterialLocalizations.delegate,
                GlobalWidgetsLocalizations.delegate,
                GlobalCupertinoLocalizations.delegate,
              ],
              home: screen,
            ),
          ),
        );
        await tester.pumpAndSettle();
        final header = find.byType(TabHeader);
        final title = find
            .descendant(
              of: header,
              matching: find.text(tester.widget<TabHeader>(header).title),
            )
            .hitTestable();
        expect(title, findsOneWidget);
        final viewport = find.byType(CustomScrollView);
        await tester.drag(viewport, const Offset(0, -200));
        await tester.pumpAndSettle();
        expect(title, findsNothing);
        await tester.drag(viewport, const Offset(0, 65));
        await tester.pumpAndSettle();
        expect(title, findsOneWidget);
      },
    );
  }
}
