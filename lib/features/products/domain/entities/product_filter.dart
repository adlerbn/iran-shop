import 'package:equatable/equatable.dart';
import 'package:iran_shop_hub/features/products/domain/entities/product_sort_by.dart';

export 'product_sort_by.dart';

class ProductFilter extends Equatable {
  const ProductFilter({
    this.query = '',
    this.categoryIds = const {},
    this.minPrice,
    this.maxPrice,
    this.sortBy = ProductSortBy.newest,
  });

  final String query;
  final Set<String> categoryIds;
  final int? minPrice;
  final int? maxPrice;
  final ProductSortBy sortBy;

  bool get hasActiveFilters =>
      query.trim().isNotEmpty ||
      categoryIds.isNotEmpty ||
      minPrice != null ||
      maxPrice != null ||
      sortBy != ProductSortBy.newest;

  int get activeFilterBadgeCount {
    var count = 0;
    if (categoryIds.isNotEmpty) count += categoryIds.length;
    if (minPrice != null || maxPrice != null) count += 1;
    if (sortBy != ProductSortBy.newest) count += 1;
    return count;
  }

  ProductFilter copyWith({
    String? query,
    Set<String>? categoryIds,
    int? Function()? minPrice,
    int? Function()? maxPrice,
    ProductSortBy? sortBy,
  }) {
    return ProductFilter(
      query: query ?? this.query,
      categoryIds: categoryIds ?? this.categoryIds,
      minPrice: minPrice != null ? minPrice() : this.minPrice,
      maxPrice: maxPrice != null ? maxPrice() : this.maxPrice,
      sortBy: sortBy ?? this.sortBy,
    );
  }

  ProductFilter clearFiltersKeepQuery() => ProductFilter(query: query);

  ProductFilter clearAll() => const ProductFilter();

  @override
  List<Object?> get props => [query, categoryIds, minPrice, maxPrice, sortBy];
}
