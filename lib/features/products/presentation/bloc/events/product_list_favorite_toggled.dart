part of '../product_list_event.dart';

final class ProductListFavoriteToggled extends ProductListEvent {
  const ProductListFavoriteToggled(this.product);

  final ProductSummary product;

  @override
  List<Object?> get props => [product];
}
