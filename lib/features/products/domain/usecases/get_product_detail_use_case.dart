import 'package:injectable/injectable.dart';
import 'package:iran_shop_hub/features/products/domain/repositories/product_repository.dart';
import 'package:iran_shop_hub/features/products/domain/entities/product_detail.dart';

@injectable
class GetProductDetailUseCase {
  const GetProductDetailUseCase(this._source);
  final ProductRepository _source;

  Future<ProductDetail?> call(int productId) =>
      _source.getProductById(productId);
}
