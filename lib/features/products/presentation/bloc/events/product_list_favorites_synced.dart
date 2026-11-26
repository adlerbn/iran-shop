part of '../product_list_event.dart';

final class ProductListFavoritesSynced extends ProductListEvent {
  const ProductListFavoritesSynced(this.favoriteIds);

  final Set<int> favoriteIds;

  @override
  List<Object?> get props => [favoriteIds];
}
