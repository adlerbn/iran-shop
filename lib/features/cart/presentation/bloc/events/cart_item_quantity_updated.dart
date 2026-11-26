part of '../cart_bloc.dart';

final class CartItemQuantityUpdated extends CartEvent {
  const CartItemQuantityUpdated(this.productId, this.quantity);

  final int productId;
  final int quantity;

  @override
  List<Object?> get props => [productId, quantity];
}
