import 'package:iran_shop_hub/features/cart/domain/entities/cart_item.dart';
import 'package:iran_shop_hub/features/cart/domain/entities/cart_mutation_result.dart';

export '../entities/cart_mutation_result.dart';
export '../entities/cart_mutation_status.dart';

abstract interface class CartRepository {
  Stream<List<CartItem>> watchCartItems();

  Future<CartMutationResult> addToCart(int productId, {int delta = 1});

  Future<CartMutationResult> updateQuantity(int productId, int quantity);

  Future<void> removeFromCart(int productId);

  Future<void> clearCart();
}
