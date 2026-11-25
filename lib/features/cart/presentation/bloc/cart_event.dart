part of 'cart_bloc.dart';

sealed class CartEvent extends Equatable {
  const CartEvent();

  @override
  List<Object?> get props => [];
}

final class CartStarted extends CartEvent {
  const CartStarted();
}

final class _CartItemsUpdated extends CartEvent {
  const _CartItemsUpdated(this.items);

  final List<CartItem> items;

  @override
  List<Object?> get props => [items];
}

final class CartItemAdded extends CartEvent {
  const CartItemAdded(this.product, {this.delta = 1});

  final ProductSummary product;
  final int delta;

  @override
  List<Object?> get props => [product, delta];
}

final class CartItemQuantityUpdated extends CartEvent {
  const CartItemQuantityUpdated(this.productId, this.quantity);

  final int productId;
  final int quantity;

  @override
  List<Object?> get props => [productId, quantity];
}

final class CartItemRemoved extends CartEvent {
  const CartItemRemoved(this.productId);

  final int productId;

  @override
  List<Object?> get props => [productId];
}

final class CartCleared extends CartEvent {
  const CartCleared();
}
