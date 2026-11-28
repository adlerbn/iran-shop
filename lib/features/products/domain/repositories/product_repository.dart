import 'package:iran_shop_hub/features/products/domain/catalog_defaults.dart';
import 'package:iran_shop_hub/features/products/domain/entities/category_item.dart';
import 'package:iran_shop_hub/features/products/domain/entities/product_detail.dart';
import 'package:iran_shop_hub/features/products/domain/entities/product_filter.dart';
import 'package:iran_shop_hub/features/products/domain/entities/product_page_result.dart';

export '../entities/product_page_result.dart';

abstract interface class ProductRepository {
  Future<ProductPageResult> fetchProductsPage({
    required ProductFilter filter,
    required int page,
    int pageSize = CatalogDefaults.pageSize,
  });

  Future<ProductDetail?> getProductById(int productId);

  Future<List<CategoryItem>> getCategories();

  Future<({int minPrice, int maxPrice})> getPriceBounds();

  Future<int> getTotalProductCount();

  Stream<Set<int>> watchFavoriteIds();
}
