import 'package:iran_shop_hub/features/products/domain/entities/category_item.dart';
import 'package:iran_shop_hub/features/products/domain/entities/product_detail.dart';
import 'package:iran_shop_hub/features/products/domain/entities/product_filter.dart';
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

abstract interface class ProductRepository {
  Future<ProductPageResult> fetchProductsPage({
    required ProductFilter filter,
    required int page,
    int pageSize = 20,
  });

  Future<ProductDetail?> getProductById(int productId);

  Future<List<CategoryItem>> getCategories();

  Future<({int minPrice, int maxPrice})> getPriceBounds();

  Future<int> getTotalProductCount();

  Stream<Set<int>> watchFavoriteIds();
}
