import 'package:equatable/equatable.dart';
import 'package:iran_shop_hub/features/products/domain/entities/product_summary.dart';

class CartItem extends Equatable {
  const CartItem({
    required this.product,
    required this.quantity,
  });

  final ProductSummary product;
  final int quantity;

  int get lineTotal => product.price * quantity;
  bool get canIncrement => quantity < product.stock;
  bool get canDecrement => quantity > 1;

  CartItem copyWith({
    ProductSummary? product,
    int? quantity,
  }) {
    return CartItem(
      product: product ?? this.product,
      quantity: quantity ?? this.quantity,
    );
  }

  @override
  List<Object?> get props => [product, quantity];
}
