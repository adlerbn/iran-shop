import 'package:iran_shop_hub/features/products/domain/entities/product_summary.dart';
import 'package:iran_shop_hub/core/analytics/analytics_service.dart';
import 'package:injectable/injectable.dart';
import 'package:iran_shop_hub/features/cart/domain/repositories/cart_repository.dart';

@injectable
class AddToCartUseCase {
  const AddToCartUseCase(this._source, this._analytics);
  final AnalyticsService _analytics;
  final CartRepository _source;

  Future<CartMutationResult> call(
    ProductSummary product, {
    int delta = 1,
  }) async {
    final result = await _source.addToCart(product.id, delta: delta);
    if (delta > 0 && result.status == CartMutationStatus.success) {
      await _analytics.logAddToCart(
        productId: product.id,
        productName: product.name,
        quantity: delta,
        price: product.price,
      );
    }
    return result;
  }
}
