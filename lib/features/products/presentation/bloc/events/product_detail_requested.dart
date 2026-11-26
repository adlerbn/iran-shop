part of '../product_detail_bloc.dart';

final class ProductDetailRequested extends ProductDetailEvent {
  const ProductDetailRequested(this.productId);

  final int productId;

  @override
  List<Object?> get props => [productId];
}
