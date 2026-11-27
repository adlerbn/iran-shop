import 'package:injectable/injectable.dart';
import 'package:iran_shop_hub/features/favorites/domain/repositories/favorites_repository.dart';
import 'package:iran_shop_hub/features/products/domain/entities/product_summary.dart';

@injectable
class WatchFavoritesUseCase {
  const WatchFavoritesUseCase(this._source);
  final FavoritesRepository _source;

  Stream<List<ProductSummary>> call() => _source.watchFavorites();
}
