import 'package:injectable/injectable.dart';
import 'package:iran_shop_hub/features/cart/domain/repositories/cart_repository.dart';

@injectable
class UpdateCartQuantityUseCase {
  const UpdateCartQuantityUseCase(this._source);
  final CartRepository _source;

  Future<CartMutationResult> call(int productId, int quantity) =>
      _source.updateQuantity(productId, quantity);
}
