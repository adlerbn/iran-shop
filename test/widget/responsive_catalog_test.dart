import 'package:iran_shop_hub/features/products/domain/entities/product_filter.dart';
import 'package:iran_shop_hub/features/favorites/presentation/bloc/favorites_cubit.dart';
import 'package:iran_shop_hub/features/favorites/presentation/pages/favorites_page.dart';
import 'package:iran_shop_hub/features/products/presentation/widgets/product_card.dart';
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
import 'package:iran_shop_hub/features/products/domain/entities/product_detail.dart';
import 'package:iran_shop_hub/features/products/domain/entities/product_image.dart';
import 'package:iran_shop_hub/features/products/domain/entities/product_summary.dart';
import 'package:iran_shop_hub/features/products/presentation/bloc/product_detail_bloc.dart';
import 'package:iran_shop_hub/features/products/presentation/bloc/product_list_bloc.dart';
import 'package:iran_shop_hub/features/products/presentation/bloc/product_list_event.dart';
import 'package:iran_shop_hub/features/products/presentation/bloc/product_list_state.dart';
import 'package:iran_shop_hub/features/products/presentation/pages/products_home_page.dart';
import 'package:iran_shop_hub/features/products/presentation/widgets/product_detail_view.dart';
import 'package:iran_shop_hub/l10n/app_localizations.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';

class _ListBloc extends MockBloc<ProductListEvent, ProductListState>
    implements ProductListBloc;

class _DetailBloc extends MockBloc<ProductDetailEvent, ProductDetailState>
    implements ProductDetailBloc;

class _Cart extends MockBloc<CartEvent, CartState> implements CartBloc;

class _Notifications extends MockBloc<NotificationsEvent, NotificationsState>
    implements NotificationsBloc;

class _Favorites extends MockCubit<FavoritesState> implements FavoritesCubit;

void main() {
  for (final size in [
    const Size(320, 640),
    const Size(390, 844),
    const Size(768, 1024),
    const Size(844, 390),
    const Size(1280, 800),
  ]) {
    testWidgets(
      'search listing and product gallery at ${size.width} x ${size.height}',
      (tester) async {
        await tester.binding.setSurfaceSize(size);
        addTearDown(() => tester.binding.setSurfaceSize(null));
        final product = ProductSummary(
          id: 42,
          name: 'گوشی موبایل اپل مدل آیفون ۱۷',
          price: 149999000,
          stock: 3,
          imageCount: 300,
          categoryId: 'mobile',
          categoryName: 'موبایل',
          createdAt: DateTime(2026),
          isFavorite: false,
        );
        final images = List.generate(
          300,
          (i) => ProductImage(
            productId: 42,
            index: i,
            angleLabel: 'نمای روبرو',
            caption: '',
            primaryColorHex: 0xff123456,
            accentColorHex: 0xff986543,
          ),
        );
        final favorites = _Favorites();
        final saved = product.copyWith(isFavorite: true);
        when(() => favorites.state)
            .thenReturn(FavoritesState(items: [saved], isLoading: false));
        when(() => favorites.removeFavorite(saved)).thenAnswer((_) async {});
        final list = _ListBloc();
        final detail = _DetailBloc();
        final cart = _Cart();
        final notifications = _Notifications();
        when(() => list.state).thenReturn(
          ProductListState(
            status: ProductListStatus.loaded,
            products: [product],
          ),
        );
        when(() => detail.state).thenReturn(
          ProductDetailState(
            status: ProductDetailStatus.loaded,
            detail: ProductDetail(
              summary: product,
              images: images,
              specs: const [],
              description: 'توضیحات محصول',
            ),
          ),
        );
        when(() => cart.state).thenReturn(const CartState());
        when(() => notifications.state).thenReturn(const NotificationsState());
        Future<void> show(Widget screen) async {
          await tester.pumpWidget(
            MultiBlocProvider(
              providers: [
                BlocProvider<FavoritesCubit>.value(value: favorites),
                BlocProvider<ProductListBloc>.value(value: list),
                BlocProvider<ProductDetailBloc>.value(value: detail),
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
          await tester.pump();
          expect(tester.takeException(), isNull);
        }

        await show(const ProductsHomePage());
        expect(find.byType(TextField), findsOneWidget);
        final card = tester.widget<ProductCard>(find.byType(ProductCard).first);
        expect(card.horizontal, size.width < 480);
        expect(find.byTooltip('افزودن به سبد خرید'), findsNothing);
        await tester.enterText(find.byType(TextField), 'اپل');
        verify(() => list.add(const ProductListSearchChanged('اپل'))).called(1);
        await show(const FavoritesPage());
        expect(
          tester.widget<ProductCard>(find.byType(ProductCard)).horizontal,
          card.horizontal,
        );
        await tester.tap(find.byTooltip('حذف از علاقه‌مندی‌ها'));
        verify(() => favorites.removeFavorite(saved)).called(1);
        if (size.width == 390) {
          when(() => favorites.state).thenReturn(
            FavoritesState(items: List.filled(30, saved), isLoading: false),
          );
          await show(const SizedBox.shrink());
          await show(const FavoritesPage());
          final header = find.text('علاقه‌مندی‌ها').hitTestable();
          expect(header, findsOneWidget);
          await tester.drag(find.byType(CustomScrollView), const Offset(0, -360));
          await tester.pumpAndSettle();
          expect(header, findsNothing);
          await tester.drag(find.byType(CustomScrollView), const Offset(0, 100));
          await tester.pumpAndSettle();
          expect(header, findsOneWidget);
        }
        await show(const ProductDetailView(productId: 42));
        expect(
          find.descendant(
            of: find.byType(AppBar),
            matching: find.text(product.name),
          ),
          findsNothing,
        );
        expect(
          find.descendant(
            of: find.byType(AppBar),
            matching: find.byTooltip('برو به سبد خرید'),
          ),
          findsOneWidget,
        );
        expect(find.byTooltip('افزودن به علاقه‌مندی‌ها'), findsOneWidget);
        final gallery = tester.getRect(find.byType(PageView));
        expect(gallery.height, lessThanOrEqualTo(256));
        expect(
          tester
              .widget<PageView>(find.byType(PageView))
              .controller!
              .viewportFraction,
          lessThan(1),
        );
        if (size.width >= 720) expect(gallery.width, lessThan(size.width / 2));
        expect(find.bySemanticsLabel('۱۴۹٬۹۹۹٬۰۰۰ تومان'), findsWidgets);
        when(() => list.state).thenReturn(
          const ProductListState(
            status: ProductListStatus.loaded,
            filter: ProductFilter(query: 'hhh'),
          ),
        );
        tester.view.viewInsets = FakeViewPadding(
          bottom: size.height * tester.view.devicePixelRatio * 0.48,
        );
        addTearDown(tester.view.resetViewInsets);
        await show(const ProductsHomePage());
        final clear = find.text('پاک کردن فیلترها');
        await tester.scrollUntilVisible(clear, 120, scrollable: find.byType(Scrollable).first);
        await tester.pumpAndSettle();
        expect(clear.hitTestable(), findsOneWidget);
        expect(tester.takeException(), isNull);
      },
    );
  }
}
