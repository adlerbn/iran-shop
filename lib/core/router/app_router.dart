import 'package:iran_shop_hub/core/router/widgets/app_shell.dart';
import 'package:go_router/go_router.dart';
import 'package:iran_shop_hub/features/auth/presentation/pages/account_page.dart';
import 'package:iran_shop_hub/features/auth/presentation/pages/login_page.dart';
import 'package:iran_shop_hub/features/cart/presentation/pages/cart_page.dart';
import 'package:iran_shop_hub/features/favorites/presentation/pages/favorites_page.dart';
import 'package:iran_shop_hub/features/notifications/presentation/pages/diagnostics_page.dart';
import 'package:iran_shop_hub/features/notifications/presentation/pages/notifications_page.dart';
import 'package:iran_shop_hub/features/notifications/presentation/pages/promo_topic_page.dart';
import 'package:iran_shop_hub/features/products/presentation/pages/product_detail_page.dart';
import 'package:iran_shop_hub/features/products/presentation/pages/products_home_page.dart';

GoRouter createAppRouter({String initialLocation = '/products'}) {
  return GoRouter(
    initialLocation: initialLocation,
    routes: [
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return AppShell(navigationShell: navigationShell);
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
