import 'package:iran_shop_hub/core/design_system/widgets/app_icon.dart';
import 'package:iran_shop_hub/l10n/app_language.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tabler_icons_next/tabler_icons_next.dart' as tabler;

class CartQuantityControl extends StatelessWidget {
  const CartQuantityControl({
    required this.quantity,
    required this.stock,
    required this.onDecrease,
    required this.onIncrease,
    super.key,
  });
  final int quantity;
  final int stock;
  final VoidCallback onDecrease;
  final VoidCallback onIncrease;

  @override
  Widget build(BuildContext context) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      IconButton(
        onPressed: quantity < stock ? onIncrease : null,
        tooltip: context.strings.increaseQuantity,
        icon: const AppIcon(tabler.Plus.new, size: 18),
      ),
      Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(context.digits(quantity)),
          if (quantity >= stock)
            Text(
              context.strings.stockLimit,
              style: Theme.of(context).textTheme.labelSmall,
            ),
        ],
      ),
      IconButton(
        onPressed: onDecrease,
        tooltip: quantity == 1
            ? context.strings.removeItem
            : context.strings.decreaseQuantity,
        icon: AppIcon(
          quantity == 1 ? tabler.Trash.new : tabler.Minus.new,
          size: 18,
        ),
      ),
    ],
  );
}
