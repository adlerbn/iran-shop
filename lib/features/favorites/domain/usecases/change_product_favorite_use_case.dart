import 'package:injectable/injectable.dart';
import 'package:iran_shop_hub/core/analytics/analytics_service.dart';
import 'package:iran_shop_hub/features/favorites/domain/repositories/favorites_repository.dart';
import 'package:iran_shop_hub/features/products/domain/entities/product_summary.dart';

@injectable
class ChangeProductFavoriteUseCase {
  const ChangeProductFavoriteUseCase(this._repository, this._analytics);
  final FavoritesRepository _repository;
  final AnalyticsService _analytics;

  Future<void> toggle(ProductSummary product) async {
    final added = await _repository.toggleFavorite(product.id);
    await _record(product, added);
  }

  Future<void> remove(ProductSummary product) async {
    await _repository.removeFavorite(product.id);
    await _record(product, false);
  }

  Future<void> _record(ProductSummary product, bool added) =>
      _analytics.logAddToFavorites(
        productId: product.id,
        productName: product.name,
        added: added,
      );
}
