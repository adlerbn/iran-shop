import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:iran_shop_hub/features/auth/presentation/pages/account_page.dart';
import 'package:iran_shop_hub/features/auth/presentation/pages/login_page.dart';
import 'package:iran_shop_hub/features/cart/presentation/bloc/cart_bloc.dart';
import 'package:iran_shop_hub/features/cart/presentation/pages/cart_page.dart';
import 'package:iran_shop_hub/features/favorites/presentation/bloc/favorites_cubit.dart';
import 'package:iran_shop_hub/features/favorites/presentation/pages/favorites_page.dart';
import 'package:iran_shop_hub/features/notifications/presentation/pages/diagnostics_page.dart';
import 'package:iran_shop_hub/features/notifications/presentation/pages/notifications_page.dart';
import 'package:iran_shop_hub/features/notifications/presentation/pages/promo_topic_page.dart';
import 'package:iran_shop_hub/features/products/presentation/pages/product_detail_page.dart';
import 'package:iran_shop_hub/features/products/presentation/pages/products_home_page.dart';
import 'package:material_ui/material_ui.dart';

GoRouter createAppRouter({String initialLocation = '/products'}) {
  return GoRouter(
    initialLocation: initialLocation,
    routes: [
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return _AppShell(navigationShell: navigationShell);
        },
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/products',
                builder: (context, state) => const ProductsHomePage(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/favorites',
                builder: (context, state) => const FavoritesPage(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/cart',
                builder: (context, state) => const CartPage(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/account',
                builder: (context, state) => const AccountPage(),
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        path: '/products/:id',
        builder: (context, state) {
          final id = int.tryParse(state.pathParameters['id'] ?? '') ?? 1;
          return ProductDetailPage(productId: id);
        },
      ),
      GoRoute(
        path: '/notifications',
        builder: (context, state) => const NotificationsPage(),
      ),
      GoRoute(
        path: '/promo/:topicId',
        builder: (context, state) {
          final topicId = state.pathParameters['topicId'] ?? 'autumn-festival';
          return PromoTopicPage(topicId: topicId);
        },
      ),
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginPage(),
      ),
      GoRoute(
        path: '/diagnostics',
        builder: (context, state) => const DiagnosticsPage(),
      ),
    ],
  );
}

class _AppShell extends StatelessWidget {
  const _AppShell({required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.sizeOf(context).width >= 840;
    final favCount = context.select<FavoritesCubit, int>(
      (cubit) => cubit.state.items.length,
    );
    final cartCount = context.select<CartBloc, int>(
      (bloc) => bloc.state.totalItemsCount,
    );

    void onDestinationSelected(int index) {
      navigationShell.goBranch(
        index,
        initialLocation: index == navigationShell.currentIndex,
      );
    }

    if (isWide) {
      return Scaffold(
        body: Row(
          children: [
            NavigationRail(
              selectedIndex: navigationShell.currentIndex,
              onDestinationSelected: onDestinationSelected,
              labelType: NavigationRailLabelType.all,
              destinations: [
                const NavigationRailDestination(
                  icon: Icon(Icons.storefront_outlined),
                  selectedIcon: Icon(Icons.storefront_rounded),
                  label: Text('فروشگاه'),
                ),
                NavigationRailDestination(
                  icon: favCount > 0
                      ? Badge.count(
                          count: favCount,
                          child: const Icon(Icons.favorite_border_rounded),
                        )
                      : const Icon(Icons.favorite_border_rounded),
                  selectedIcon: const Icon(Icons.favorite_rounded),
                  label: const Text('علاقه‌مندی‌ها'),
                ),
                NavigationRailDestination(
                  icon: cartCount > 0
                      ? Badge.count(
                          count: cartCount,
                          child: const Icon(Icons.shopping_cart_outlined),
                        )
                      : const Icon(Icons.shopping_cart_outlined),
                  selectedIcon: const Icon(Icons.shopping_cart_rounded),
                  label: const Text('سبد خرید'),
                ),
                const NavigationRailDestination(
                  icon: Icon(Icons.person_outline_rounded),
                  selectedIcon: Icon(Icons.person_rounded),
                  label: Text('حساب کاربری'),
                ),
              ],
            ),
            const VerticalDivider(width: 1),
            Expanded(child: navigationShell),
          ],
        ),
      );
    }

    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: NavigationBar(
        selectedIndex: navigationShell.currentIndex,
        onDestinationSelected: onDestinationSelected,
        destinations: [
          const NavigationDestination(
            icon: Icon(Icons.storefront_outlined),
            selectedIcon: Icon(Icons.storefront_rounded),
            label: 'فروشگاه',
          ),
          NavigationDestination(
            icon: favCount > 0
                ? Badge.count(
                    count: favCount,
                    child: const Icon(Icons.favorite_border_rounded),
                  )
                : const Icon(Icons.favorite_border_rounded),
            selectedIcon: const Icon(Icons.favorite_rounded),
            label: 'علاقه‌مندی‌ها',
          ),
          NavigationDestination(
            icon: cartCount > 0
                ? Badge.count(
                    count: cartCount,
                    child: const Icon(Icons.shopping_cart_outlined),
                  )
                : const Icon(Icons.shopping_cart_outlined),
            selectedIcon: const Icon(Icons.shopping_cart_rounded),
            label: 'سبد خرید',
          ),
          const NavigationDestination(
            icon: Icon(Icons.person_outline_rounded),
            selectedIcon: Icon(Icons.person_rounded),
            label: 'حساب من',
          ),
        ],
      ),
    );
  }
}
