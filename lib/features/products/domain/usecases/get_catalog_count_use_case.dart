import 'package:injectable/injectable.dart';
import 'package:iran_shop_hub/features/products/domain/repositories/product_repository.dart';

@injectable
class GetCatalogCountUseCase {
  const GetCatalogCountUseCase(this._source);
  final ProductRepository _source;

  Future<int> call() => _source.getTotalProductCount();
}
