import 'package:iran_shop_hub/features/cart/domain/entities/cart_item.dart';

enum CartMutationStatus { success, outOfStock, maxStockReached, productNotFound }

class CartMutationResult {
  const CartMutationResult({
    required this.status,
    required this.newQuantity,
    required this.availableStock,
  });

  final CartMutationStatus status;
  final int newQuantity;
  final int availableStock;
}

abstract interface class CartRepository {
  Stream<List<CartItem>> watchCartItems();

  Future<CartMutationResult> addToCart(int productId, {int delta = 1});

  Future<CartMutationResult> updateQuantity(int productId, int quantity);

  Future<void> removeFromCart(int productId);

  Future<void> clearCart();
}
