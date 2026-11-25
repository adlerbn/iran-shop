import 'package:iran_shop_hub/features/products/domain/entities/product_summary.dart';

abstract interface class FavoritesRepository {
  Stream<List<ProductSummary>> watchFavorites();

  Future<bool> toggleFavorite(int productId);

  Future<void> removeFavorite(int productId);
}
