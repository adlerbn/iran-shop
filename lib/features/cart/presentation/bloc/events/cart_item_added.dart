part of '../cart_bloc.dart';

final class CartItemAdded extends CartEvent {
  const CartItemAdded(this.product, {this.delta = 1});

  final ProductSummary product;
  final int delta;

  @override
  List<Object?> get props => [product, delta];
}
