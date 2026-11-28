import 'package:iran_shop_hub/features/products/domain/catalog_defaults.dart';
import 'package:injectable/injectable.dart';
import 'package:iran_shop_hub/features/products/domain/repositories/product_repository.dart';
import 'package:iran_shop_hub/features/products/domain/entities/product_filter.dart';

@injectable
class SearchProductsUseCase {
  const SearchProductsUseCase(this._source);
  final ProductRepository _source;

  Future<ProductPageResult> call({
    required ProductFilter filter,
    required int page,
    int pageSize = CatalogDefaults.pageSize,
  }) =>
      _source.fetchProductsPage(filter: filter, page: page, pageSize: pageSize);
}
