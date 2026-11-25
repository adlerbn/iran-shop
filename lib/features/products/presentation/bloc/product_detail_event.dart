part of 'product_detail_bloc.dart';

sealed class ProductDetailEvent extends Equatable {
  const ProductDetailEvent();

  @override
  List<Object?> get props => [];
}

final class ProductDetailRequested extends ProductDetailEvent {
  const ProductDetailRequested(this.productId);

  final int productId;

  @override
  List<Object?> get props => [productId];
}

final class ProductDetailImageSelected extends ProductDetailEvent {
  const ProductDetailImageSelected(this.index);

  final int index;

  @override
  List<Object?> get props => [index];
}

final class ProductDetailFavoriteToggled extends ProductDetailEvent {
  const ProductDetailFavoriteToggled();
}

final class ProductDetailFavoritesSynced extends ProductDetailEvent {
  const ProductDetailFavoritesSynced(this.favoriteIds);

  final Set<int> favoriteIds;

  @override
  List<Object?> get props => [favoriteIds];
}
