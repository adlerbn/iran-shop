import 'package:injectable/injectable.dart';
import 'package:iran_shop_hub/features/cart/domain/repositories/cart_repository.dart';
import 'package:iran_shop_hub/features/cart/domain/entities/cart_item.dart';

@injectable
class WatchCartUseCase {
  const WatchCartUseCase(this._source);
  final CartRepository _source;

  Stream<List<CartItem>> call() => _source.watchCartItems();
}
