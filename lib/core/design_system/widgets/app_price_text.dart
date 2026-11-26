import 'package:flutter_svg/flutter_svg.dart';
import 'package:iran_shop_hub/l10n/app_language.dart';
import 'package:iran_shop_hub/core/design_system/app_tokens.dart';
import 'package:iran_shop_hub/core/utils/persian_text_normalizer.dart';
import 'package:material_ui/material_ui.dart';

class AppPriceText extends StatelessWidget {
  const AppPriceText({
    required this.price,
    this.style,
    this.unitSize = 14,
    super.key,
  });

  final int price;
  final double unitSize;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    final locale = Localizations.localeOf(context);
    final amount = formatPriceAmount(price, locale);
    final label = context.strings.priceInTomans(amount);
    final textStyle =
        style ??
        context.textStyles.titleSmall?.copyWith(
          fontWeight: FontWeight.w800,
          color: context.colors.primary,
        );
    if (locale.languageCode != 'fa') return Text(label, style: textStyle);
    return Semantics(
      label: label,
      excludeSemantics: true,
      child: FittedBox(
        alignment: AlignmentDirectional.centerStart,
        fit: BoxFit.scaleDown,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(amount, style: textStyle),
            const SizedBox(width: 4),
            SvgPicture.asset(
              'assets/icons/toman.svg',
              width: unitSize,
              height: unitSize,
              colorFilter: ColorFilter.mode(
                textStyle?.color ?? context.colors.onSurface,
                BlendMode.srcIn,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
