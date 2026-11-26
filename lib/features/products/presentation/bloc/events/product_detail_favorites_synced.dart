part of '../product_detail_bloc.dart';

final class ProductDetailFavoritesSynced extends ProductDetailEvent {
  const ProductDetailFavoritesSynced(this.favoriteIds);

  final Set<int> favoriteIds;

  @override
  List<Object?> get props => [favoriteIds];
}
