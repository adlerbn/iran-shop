import 'package:injectable/injectable.dart';
import 'package:iran_shop_hub/features/products/domain/repositories/product_repository.dart';
import 'package:iran_shop_hub/features/products/domain/entities/category_item.dart';

@injectable
class GetCategoriesUseCase {
  const GetCategoriesUseCase(this._source);
  final ProductRepository _source;

  Future<List<CategoryItem>> call() => _source.getCategories();
}
