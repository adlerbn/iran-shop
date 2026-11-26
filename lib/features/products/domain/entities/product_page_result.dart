import 'package:iran_shop_hub/features/products/domain/entities/product_summary.dart';

class ProductPageResult {
  const ProductPageResult({
    required this.items,
    required this.totalMatchingCount,
    required this.hasMore,
  });

  final List<ProductSummary> items;
  final int totalMatchingCount;
  final bool hasMore;
}
