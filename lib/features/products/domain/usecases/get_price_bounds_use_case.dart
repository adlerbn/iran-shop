import 'package:injectable/injectable.dart';
import 'package:iran_shop_hub/features/products/domain/repositories/product_repository.dart';

@injectable
class GetPriceBoundsUseCase {
  const GetPriceBoundsUseCase(this._source);
  final ProductRepository _source;

  Future<({int minPrice, int maxPrice})> call() => _source.getPriceBounds();
}
