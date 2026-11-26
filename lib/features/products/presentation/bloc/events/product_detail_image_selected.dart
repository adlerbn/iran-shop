part of '../product_detail_bloc.dart';

final class ProductDetailImageSelected extends ProductDetailEvent {
  const ProductDetailImageSelected(this.index);

  final int index;

  @override
  List<Object?> get props => [index];
}
