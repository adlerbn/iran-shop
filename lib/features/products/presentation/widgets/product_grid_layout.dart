import 'package:iran_shop_hub/core/design_system/app_breakpoints.dart';
import 'package:flutter/rendering.dart';
import 'package:iran_shop_hub/core/design_system/app_tokens.dart';

class ProductGridLayout {
  const ProductGridLayout(this.width);
  final double width;
  bool get horizontal => width < AppBreakpoints.horizontalProductCard;
  SliverGridDelegateWithFixedCrossAxisCount get delegate =>
      SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: horizontal ? 1 : (width / 280).floor().clamp(2, 8),
        mainAxisSpacing: AppSpacing.sm,
        crossAxisSpacing: AppSpacing.sm,
        mainAxisExtent: horizontal ? 164 : 294,
      );
}
