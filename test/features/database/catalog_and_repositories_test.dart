import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:iran_shop_hub/core/database/app_database.dart';
import 'package:iran_shop_hub/core/database/catalog_seeder.dart';
import 'package:iran_shop_hub/features/auth/data/repositories/local_auth_repository.dart';
import 'package:iran_shop_hub/features/cart/data/repositories/drift_cart_repository.dart';
import 'package:iran_shop_hub/features/cart/domain/repositories/cart_repository.dart';
import 'package:iran_shop_hub/features/favorites/data/repositories/drift_favorites_repository.dart';
import 'package:iran_shop_hub/features/products/data/repositories/drift_product_repository.dart';
import 'package:iran_shop_hub/features/products/domain/entities/product_filter.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  late AppDatabase db;
  late CatalogSeeder seeder;
  late DriftProductRepository productRepo;
  late DriftFavoritesRepository favoritesRepo;
  late DriftCartRepository cartRepo;

  setUpAll(() async {
    db = AppDatabase(NativeDatabase.memory());
    seeder = CatalogSeeder(db);
    await seeder.seedIfNeeded();
    productRepo = DriftProductRepository(db);
    favoritesRepo = DriftFavoritesRepository(db);
    cartRepo = DriftCartRepository(db);
  });

  tearDownAll(() async {
    await db.close();
  });

  test('seeds 10,500+ products and does not reseed unnecessarily', () async {
    final total = await productRepo.getTotalProductCount();
    expect(total, greaterThanOrEqualTo(10000));

    final reseeded = await seeder.seedIfNeeded();
    expect(reseeded, isFalse);
  });

  test(
    'paginates products in pages of 20 with no duplicate IDs across pages',
    () async {
      final p0 = await productRepo.fetchProductsPage(
        filter: const ProductFilter(),
        page: 0,
      );
      final p1 = await productRepo.fetchProductsPage(
        filter: const ProductFilter(),
        page: 1,
      );

      expect(p0.items.length, 20);
      expect(p1.items.length, 20);
      expect(p0.hasMore, isTrue);

      final ids0 = p0.items.map((e) => e.id).toSet();
      final ids1 = p1.items.map((e) => e.id).toSet();
      expect(ids0.intersection(ids1), isEmpty);
    },
  );

  test(
    'supports simultaneous search, category, price range, and sorting',
    () async {
      const filter = ProductFilter(
        query: 'هدفون',
        categoryIds: {'electronics'},
        minPrice: 1000000,
        maxPrice: 20000000,
        sortBy: ProductSortBy.priceAsc,
      );

      final result = await productRepo.fetchProductsPage(
        filter: filter,
        page: 0,
      );

      expect(result.items, isNotEmpty);
      for (var i = 0; i < result.items.length; i++) {
        final item = result.items[i];
        expect(item.categoryId, 'electronics');
        expect(item.price, inInclusiveRange(1000000, 20000000));
        if (i > 0) {
          expect(item.price, greaterThanOrEqualTo(result.items[i - 1].price));
        }
      }
    },
  );

  test('delivers 100 to 300 images simultaneously in ProductDetail', () async {
    for (final id in [1, 17, 250, 5432, 10500]) {
      final detail = await productRepo.getProductById(id);
      expect(detail, isNotNull);
      expect(detail!.images.length, inInclusiveRange(100, 300));
      expect(detail.specs, isNotEmpty);
    }
  });

  test('toggles favorites and persists state in SQLite', () async {
    final added = await favoritesRepo.toggleFavorite(50);
    expect(added, isTrue);

    final detail = await productRepo.getProductById(50);
    expect(detail?.summary.isFavorite, isTrue);

    await favoritesRepo.removeFavorite(50);
    final updated = await productRepo.getProductById(50);
    expect(updated?.summary.isFavorite, isFalse);
  });

  test('cart enforces available stock and out-of-stock rules', () async {
    // Product 19 has i % 19 == 0 -> stock == 0 in CatalogSeeder.
    final outResult = await cartRepo.addToCart(19);
    expect(outResult.status, CartMutationStatus.outOfStock);

    // Product 1 has non-zero stock.
    final detail1 = await productRepo.getProductById(1);
    final stock = detail1!.summary.stock;
    expect(stock, greaterThan(0));

    final overResult = await cartRepo.updateQuantity(1, stock + 5);
    expect(overResult.status, CartMutationStatus.maxStockReached);
    expect(overResult.newQuantity, stock);

    await cartRepo.clearCart();
  });

  test('demo login requires an exact password and a known email', () async {
    SharedPreferences.setMockInitialValues({
      'iran_shop_hub_auth_user_v1': '{"id":"legacy"}',
    });
    final repo = LocalAuthRepository(
      prefs: await SharedPreferences.getInstance(),
    );
    expect(await repo.getCurrentUser(), isNull);
    for (final pair in [
      ('ali@iranshop.ir', 'wrong-password'),
      ('unknown@example.com', 'password123'),
      ('sara@iranshop.ir', 'password123 '),
    ]) {
      expect(await repo.login(email: pair.$1, password: pair.$2), isNull);
      expect(await repo.getCurrentUser(), isNull);
    }
    expect(
      (await repo.login(
        email: ' SARA@IRANSHOP.IR ',
        password: 'password123',
      ))?.email,
      'sara@iranshop.ir',
    );
  });

  test('invalid stored profiles restore as a signed-out session', () async {
    for (final raw in ['{', '[]', '{"fullName":""}']) {
      SharedPreferences.setMockInitialValues({
        'iran_shop_hub_auth_user_v2': raw,
      });
      final repo = LocalAuthRepository(
        prefs: await SharedPreferences.getInstance(),
      );
      expect(await repo.getCurrentUser(), isNull);
    }
  });

  test('LocalAuthRepository persists user session across instances', () async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();

    final auth1 = LocalAuthRepository(prefs: prefs);
    expect(await auth1.getCurrentUser(), isNull);

    final user = await auth1.login(
      email: 'ali@iranshop.ir',
      password: 'password123',
    );
    expect(user?.fullName, 'علی رضایی');

    // Simulate app restart with a fresh repository instance sharing prefs.
    final auth2 = LocalAuthRepository(prefs: prefs);
    final restored = await auth2.getCurrentUser();
    expect(restored?.email, 'ali@iranshop.ir');

    await auth2.logout();
    expect(await auth2.getCurrentUser(), isNull);
  });
}
