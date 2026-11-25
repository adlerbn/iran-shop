import 'package:equatable/equatable.dart';
import 'package:iran_shop_hub/features/products/domain/entities/product_filter.dart';
import 'package:iran_shop_hub/features/products/domain/entities/product_summary.dart';

sealed class ProductListEvent extends Equatable {
  const ProductListEvent();

  @override
  List<Object?> get props => [];
}

final class ProductListStarted extends ProductListEvent {
  const ProductListStarted();
}

final class ProductListRefreshed extends ProductListEvent {
  const ProductListRefreshed();
}

final class ProductListNextPageRequested extends ProductListEvent {
  const ProductListNextPageRequested();
}

final class ProductListSearchChanged extends ProductListEvent {
  const ProductListSearchChanged(this.query);

  final String query;

  @override
  List<Object?> get props => [query];
}

final class ProductListFilterApplied extends ProductListEvent {
  const ProductListFilterApplied(this.filter);

  final ProductFilter filter;

  @override
  List<Object?> get props => [filter];
}

final class ProductListFiltersCleared extends ProductListEvent {
  const ProductListFiltersCleared();
}

final class ProductListFavoriteToggled extends ProductListEvent {
  const ProductListFavoriteToggled(this.product);

  final ProductSummary product;

  @override
  List<Object?> get props => [product];
}

final class ProductListFavoritesSynced extends ProductListEvent {
  const ProductListFavoritesSynced(this.favoriteIds);

  final Set<int> favoriteIds;

  @override
  List<Object?> get props => [favoriteIds];
}
