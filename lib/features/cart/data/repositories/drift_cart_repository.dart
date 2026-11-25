import 'package:injectable/injectable.dart';
import 'package:drift/drift.dart';
import 'package:iran_shop_hub/core/database/app_database.dart';
import 'package:iran_shop_hub/features/cart/domain/entities/cart_item.dart';
import 'package:iran_shop_hub/features/cart/domain/repositories/cart_repository.dart';
import 'package:iran_shop_hub/features/products/domain/entities/product_summary.dart';

@LazySingleton(as: CartRepository)
class DriftCartRepository implements CartRepository {
  DriftCartRepository(this._db);

  final AppDatabase _db;

  @override
  Stream<List<CartItem>> watchCartItems() {
    final query = _db.select(_db.cartEntries).join([
      innerJoin(
        _db.products,
        _db.products.id.equalsExp(_db.cartEntries.productId),
      ),
    ])
      ..orderBy([OrderingTerm.desc(_db.cartEntries.addedAt)]);

    return query.watch().map(
          (rows) => rows.map((row) {
            final entry = row.readTable(_db.cartEntries);
            final p = row.readTable(_db.products);
            return CartItem(
              product: ProductSummary(
                id: p.id,
                name: p.name,
                price: p.price,
                categoryId: p.categoryId,
                categoryName: p.categoryName,
                stock: p.stock,
                imageCount: p.imageCount,
                createdAt: p.createdAt,
                isFavorite: p.isFavorite,
              ),
              quantity: entry.quantity,
            );
          }).toList(growable: false),
        );
  }

  @override
  Future<CartMutationResult> addToCart(int productId, {int delta = 1}) {
    return _db.transaction(() async {
      final product = await (_db.select(_db.products)
            ..where((p) => p.id.equals(productId)))
          .getSingleOrNull();
      if (product == null) {
        return const CartMutationResult(
          status: CartMutationStatus.productNotFound,
          newQuantity: 0,
          availableStock: 0,
        );
      }

      if (product.stock <= 0) {
        return const CartMutationResult(
          status: CartMutationStatus.outOfStock,
          newQuantity: 0,
          availableStock: 0,
        );
      }

      final existing = await (_db.select(_db.cartEntries)
            ..where((c) => c.productId.equals(productId)))
          .getSingleOrNull();

      final currentQty = existing?.quantity ?? 0;
      final desiredQty = currentQty + delta;

      if (desiredQty > product.stock) {
        return CartMutationResult(
          status: CartMutationStatus.maxStockReached,
          newQuantity: currentQty,
          availableStock: product.stock,
        );
      }

      if (desiredQty <= 0) {
        await (_db.delete(_db.cartEntries)
              ..where((c) => c.productId.equals(productId)))
            .go();
        return CartMutationResult(
          status: CartMutationStatus.success,
          newQuantity: 0,
          availableStock: product.stock,
        );
      }

      await _db.into(_db.cartEntries).insertOnConflictUpdate(
            CartEntriesCompanion.insert(
              productId: Value(productId),
              quantity: desiredQty,
              addedAt: existing?.addedAt ?? DateTime.now(),
            ),
          );

      return CartMutationResult(
        status: CartMutationStatus.success,
        newQuantity: desiredQty,
        availableStock: product.stock,
      );
    });
  }

  @override
  Future<CartMutationResult> updateQuantity(int productId, int quantity) {
    return _db.transaction(() async {
      final product = await (_db.select(_db.products)
            ..where((p) => p.id.equals(productId)))
          .getSingleOrNull();
      if (product == null) {
        return const CartMutationResult(
          status: CartMutationStatus.productNotFound,
          newQuantity: 0,
          availableStock: 0,
        );
      }

      if (quantity <= 0) {
        await (_db.delete(_db.cartEntries)
              ..where((c) => c.productId.equals(productId)))
            .go();
        return CartMutationResult(
          status: CartMutationStatus.success,
          newQuantity: 0,
          availableStock: product.stock,
        );
      }

      if (product.stock <= 0) {
        return const CartMutationResult(
          status: CartMutationStatus.outOfStock,
          newQuantity: 0,
          availableStock: 0,
        );
      }

      if (quantity > product.stock) {
        await _db.into(_db.cartEntries).insertOnConflictUpdate(
              CartEntriesCompanion.insert(
                productId: Value(productId),
                quantity: product.stock,
                addedAt: DateTime.now(),
              ),
            );
        return CartMutationResult(
          status: CartMutationStatus.maxStockReached,
          newQuantity: product.stock,
          availableStock: product.stock,
        );
      }

      await _db.into(_db.cartEntries).insertOnConflictUpdate(
            CartEntriesCompanion.insert(
              productId: Value(productId),
              quantity: quantity,
              addedAt: DateTime.now(),
            ),
          );

      return CartMutationResult(
        status: CartMutationStatus.success,
        newQuantity: quantity,
        availableStock: product.stock,
      );
    });
  }

  @override
  Future<void> removeFromCart(int productId) async {
    await (_db.delete(_db.cartEntries)
          ..where((c) => c.productId.equals(productId)))
        .go();
  }

  @override
  Future<void> clearCart() async {
    await _db.delete(_db.cartEntries).go();
  }
}
