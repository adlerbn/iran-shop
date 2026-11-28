import 'package:iran_shop_hub/core/design_system/app_breakpoints.dart';
import 'package:tabler_icons_next/tabler_icons_next.dart' as tabler;
import 'package:iran_shop_hub/core/design_system/widgets/app_icon.dart';
import 'package:iran_shop_hub/l10n/app_language.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:iran_shop_hub/features/cart/presentation/bloc/cart_bloc.dart';
import 'package:iran_shop_hub/features/favorites/presentation/bloc/favorites_cubit.dart';
import 'package:material_ui/material_ui.dart';

class AppShell extends StatelessWidget {
  const AppShell({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) {
    final isWide =
        MediaQuery.sizeOf(context).width >= AppBreakpoints.navigationRail;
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
                NavigationRailDestination(
                  icon: const AppIcon(tabler.BuildingStore.new),
                  selectedIcon: const AppIcon(tabler.BuildingStore.new),
                  label: Text(context.strings.shop),
                ),
                NavigationRailDestination(
                  icon: favCount > 0
                      ? Badge(
                          label: Text(context.digits(favCount)),
                          child: const AppIcon(tabler.Heart.new),
                        )
                      : const AppIcon(tabler.Heart.new),
                  selectedIcon: const AppIcon(tabler.HeartFilled.new),
                  label: Text(context.strings.favorites),
                ),
                NavigationRailDestination(
                  icon: cartCount > 0
                      ? Badge(
                          label: Text(context.digits(cartCount)),
                          child: const AppIcon(tabler.ShoppingCart.new),
                        )
                      : const AppIcon(tabler.ShoppingCart.new),
                  selectedIcon: const AppIcon(tabler.ShoppingCartFilled.new),
                  label: Text(context.strings.cart),
                ),
                NavigationRailDestination(
                  icon: const AppIcon(tabler.User.new),
                  selectedIcon: const AppIcon(tabler.UserFilled.new),
                  label: Text(context.strings.account),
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
          NavigationDestination(
            icon: const AppIcon(tabler.BuildingStore.new),
            selectedIcon: const AppIcon(tabler.BuildingStore.new),
            label: context.strings.shop,
          ),
          NavigationDestination(
            icon: favCount > 0
                ? Badge(
                    label: Text(context.digits(favCount)),
                    child: const AppIcon(tabler.Heart.new),
                  )
                : const AppIcon(tabler.Heart.new),
            selectedIcon: const AppIcon(tabler.HeartFilled.new),
            label: context.strings.favorites,
          ),
          NavigationDestination(
            icon: cartCount > 0
                ? Badge(
                    label: Text(context.digits(cartCount)),
                    child: const AppIcon(tabler.ShoppingCart.new),
                  )
                : const AppIcon(tabler.ShoppingCart.new),
            selectedIcon: const AppIcon(tabler.ShoppingCartFilled.new),
            label: context.strings.cart,
          ),
          NavigationDestination(
            icon: const AppIcon(tabler.User.new),
            selectedIcon: const AppIcon(tabler.UserFilled.new),
            label: context.strings.myAccount,
          ),
        ],
      ),
    );
  }
}
