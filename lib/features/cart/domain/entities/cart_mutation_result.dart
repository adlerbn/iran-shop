import 'package:iran_shop_hub/features/cart/domain/entities/cart_mutation_status.dart';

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
