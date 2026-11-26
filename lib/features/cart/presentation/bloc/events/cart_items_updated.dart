part of '../cart_bloc.dart';

final class _CartItemsUpdated extends CartEvent {
  const _CartItemsUpdated(this.items);

  final List<CartItem> items;

  @override
  List<Object?> get props => [items];
}
