part of '../product_list_event.dart';

final class ProductListSearchChanged extends ProductListEvent {
  const ProductListSearchChanged(this.query);

  final String query;

  @override
  List<Object?> get props => [query];
}
