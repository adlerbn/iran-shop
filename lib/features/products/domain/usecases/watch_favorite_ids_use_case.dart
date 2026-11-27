import 'package:injectable/injectable.dart';
import 'package:iran_shop_hub/features/products/domain/repositories/product_repository.dart';

@injectable
class WatchFavoriteIdsUseCase {
  const WatchFavoriteIdsUseCase(this._source);
  final ProductRepository _source;

  Stream<Set<int>> call() => _source.watchFavoriteIds();
}
