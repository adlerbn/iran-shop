import 'package:injectable/injectable.dart';
import 'package:drift/drift.dart';
import 'package:iran_shop_hub/core/database/app_database.dart';
import 'package:iran_shop_hub/features/favorites/domain/repositories/favorites_repository.dart';
import 'package:iran_shop_hub/features/products/domain/entities/product_summary.dart';

@LazySingleton(as: FavoritesRepository)
class DriftFavoritesRepository implements FavoritesRepository {
  DriftFavoritesRepository(this._db);

  final AppDatabase _db;

  @override
  Stream<List<ProductSummary>> watchFavorites() {
    final query = _db.select(_db.products)
      ..where((p) => p.isFavorite.equals(true))
      ..orderBy([(p) => OrderingTerm.desc(p.createdAt)]);

    return query.watch().map(
          (rows) => rows
              .map(
                (row) => ProductSummary(
                  id: row.id,
                  name: row.name,
                  price: row.price,
                  categoryId: row.categoryId,
                  categoryName: row.categoryName,
                  stock: row.stock,
                  imageCount: row.imageCount,
                  createdAt: row.createdAt,
                  isFavorite: row.isFavorite,
                ),
              )
              .toList(growable: false),
        );
  }

  @override
  Future<bool> toggleFavorite(int productId) {
    return _db.transaction(() async {
      final row = await (_db.select(_db.products)
            ..where((p) => p.id.equals(productId)))
          .getSingleOrNull();
      if (row == null) return false;
      final nextValue = !row.isFavorite;
      await (_db.update(_db.products)..where((p) => p.id.equals(productId)))
          .write(ProductsCompanion(isFavorite: Value(nextValue)));
      return nextValue;
    });
  }

  @override
  Future<void> removeFavorite(int productId) async {
    await (_db.update(_db.products)..where((p) => p.id.equals(productId)))
        .write(const ProductsCompanion(isFavorite: Value(false)));
  }
}
