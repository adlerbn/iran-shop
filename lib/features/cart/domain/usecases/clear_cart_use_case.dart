import 'package:injectable/injectable.dart';
import 'package:iran_shop_hub/features/cart/domain/repositories/cart_repository.dart';

@injectable
class ClearCartUseCase {
  const ClearCartUseCase(this._source);
  final CartRepository _source;

  Future<void> call() => _source.clearCart();
}
