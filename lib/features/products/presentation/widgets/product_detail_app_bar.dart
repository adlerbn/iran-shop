import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:iran_shop_hub/core/design_system/widgets/app_icon.dart';
import 'package:iran_shop_hub/features/cart/presentation/bloc/cart_bloc.dart';
import 'package:iran_shop_hub/l10n/app_language.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tabler_icons_next/tabler_icons_next.dart' as tabler;

class ProductDetailAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  const ProductDetailAppBar({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) => AppBar(
    leading:
        !Navigator.of(context).canPop() && GoRouter.maybeOf(context) != null
        ? BackButton(onPressed: () => context.go('/products'))
        : null,
    actions: [
      BlocSelector<CartBloc, CartState, int>(
        selector: (state) => state.totalItemsCount,
        builder: (context, count) => IconButton(
          tooltip: context.strings.viewCart,
          onPressed: () => context.go('/cart'),
          icon: Badge(
            isLabelVisible: count > 0,
            label: Text(context.digits(count)),
            child: const AppIcon(tabler.ShoppingCart.new),
          ),
        ),
      ),
    ],
  );
}
