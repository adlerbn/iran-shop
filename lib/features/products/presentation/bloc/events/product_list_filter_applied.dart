part of '../product_list_event.dart';

final class ProductListFilterApplied extends ProductListEvent {
  const ProductListFilterApplied(this.filter);

  final ProductFilter filter;

  @override
  List<Object?> get props => [filter];
}
