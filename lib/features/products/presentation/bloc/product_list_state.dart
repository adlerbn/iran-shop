import 'package:equatable/equatable.dart';
import 'package:iran_shop_hub/features/products/domain/entities/category_item.dart';
import 'package:iran_shop_hub/features/products/domain/entities/product_filter.dart';
import 'package:iran_shop_hub/features/products/domain/entities/product_summary.dart';

enum ProductListStatus { initial, loading, loaded, failure }

class ProductListState extends Equatable {
  const ProductListState({
    this.status = ProductListStatus.initial,
    this.products = const [],
    this.categories = const [],
    this.filter = const ProductFilter(),
    this.minBoundPrice = 0,
    this.maxBoundPrice = 50000000,
    this.currentPage = 0,
    this.hasMore = false,
    this.isLoadingMore = false,
    this.totalMatchingCount = 0,
    this.totalCatalogCount = 0,
    this.errorMessage,
  });

  final ProductListStatus status;
  final List<ProductSummary> products;
  final List<CategoryItem> categories;
  final ProductFilter filter;
  final int minBoundPrice;
  final int maxBoundPrice;
  final int currentPage;
  final bool hasMore;
  final bool isLoadingMore;
  final int totalMatchingCount;
  final int totalCatalogCount;
  final String? errorMessage;

  ProductListState copyWith({
    ProductListStatus? status,
    List<ProductSummary>? products,
    List<CategoryItem>? categories,
    ProductFilter? filter,
    int? minBoundPrice,
    int? maxBoundPrice,
    int? currentPage,
    bool? hasMore,
    bool? isLoadingMore,
    int? totalMatchingCount,
    int? totalCatalogCount,
    String? Function()? errorMessage,
  }) {
    return ProductListState(
      status: status ?? this.status,
      products: products ?? this.products,
      categories: categories ?? this.categories,
      filter: filter ?? this.filter,
      minBoundPrice: minBoundPrice ?? this.minBoundPrice,
      maxBoundPrice: maxBoundPrice ?? this.maxBoundPrice,
      currentPage: currentPage ?? this.currentPage,
      hasMore: hasMore ?? this.hasMore,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      totalMatchingCount: totalMatchingCount ?? this.totalMatchingCount,
      totalCatalogCount: totalCatalogCount ?? this.totalCatalogCount,
      errorMessage: errorMessage != null ? errorMessage() : this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [
        status,
        products,
        categories,
        filter,
        minBoundPrice,
        maxBoundPrice,
        currentPage,
        hasMore,
        isLoadingMore,
        totalMatchingCount,
        totalCatalogCount,
        errorMessage,
      ];
}
