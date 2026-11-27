import 'package:injectable/injectable.dart';
import 'package:iran_shop_hub/features/cart/domain/repositories/cart_repository.dart';

@injectable
class RemoveFromCartUseCase {
  const RemoveFromCartUseCase(this._source);
  final CartRepository _source;

  Future<void> call(int productId) => _source.removeFromCart(productId);
}
