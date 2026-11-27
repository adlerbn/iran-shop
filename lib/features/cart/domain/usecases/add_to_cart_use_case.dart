import 'package:injectable/injectable.dart';
import 'package:iran_shop_hub/features/cart/domain/repositories/cart_repository.dart';

@injectable
class AddToCartUseCase {
  const AddToCartUseCase(this._source);
  final CartRepository _source;

  Future<CartMutationResult> call(int productId, {int delta = 1}) =>
      _source.addToCart(productId, delta: delta);
}
