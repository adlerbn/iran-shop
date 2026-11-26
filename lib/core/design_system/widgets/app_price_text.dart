import 'package:iran_shop_hub/core/design_system/app_tokens.dart';
import 'package:iran_shop_hub/core/utils/persian_text_normalizer.dart';
import 'package:material_ui/material_ui.dart';

class AppPriceText extends StatelessWidget {
  const AppPriceText({required this.price, this.style, super.key});

  final int price;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    return Text(
      formatPriceToman(price),
      style:
          style ??
          context.textStyles.titleSmall?.copyWith(
            fontWeight: FontWeight.w800,
            color: context.colors.primary,
          ),
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
    );
  }
}
