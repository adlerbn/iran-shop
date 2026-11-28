import 'package:iran_shop_hub/features/products/domain/catalog_defaults.dart';

import 'dart:convert';

import 'package:injectable/injectable.dart';
import 'package:drift/drift.dart';
import 'package:iran_shop_hub/core/database/app_database.dart';
import 'package:iran_shop_hub/core/utils/persian_text_normalizer.dart';
import 'package:iran_shop_hub/features/products/domain/entities/category_item.dart';
import 'package:iran_shop_hub/features/products/domain/entities/product_detail.dart';
import 'package:iran_shop_hub/features/products/domain/entities/product_filter.dart';
import 'package:iran_shop_hub/features/products/domain/entities/product_image.dart';
import 'package:iran_shop_hub/features/products/domain/entities/product_summary.dart';
import 'package:iran_shop_hub/features/products/domain/repositories/product_repository.dart';

@LazySingleton(as: ProductRepository)
class DriftProductRepository implements ProductRepository {
  DriftProductRepository(this._db);

  final AppDatabase _db;

  static const _angleLabels = [
    'نمای روبرو',
    'نمای سه‌رخ چپ',
    'نمای سه‌رخ راست',
    'نمای پشت محصول',
    'نمای بالا (Top)',
    'جزئیات بافت و بدنه',
    'پورت‌ها و اتصالات',
    'بسته‌بندی و اقلام همراه',
    'نمای کاربردی در محیط',
    'کنتراست نور استودیویی',
  ];

  static const _palettePairs = [
    (0xFF0F766E, 0xFFF59E0B),
    (0xFF1D4ED8, 0xFF38BDF8),
    (0xFF7C3AED, 0xFFF472B6),
    (0xFF047857, 0xFFA3E635),
    (0xFFB45309, 0xFFFDE68A),
    (0xFF334155, 0xFF94A3B8),
    (0xFFBE123C, 0xFFFB7185),
    (0xFF4338CA, 0xFF818CF8),
  ];

  @override
  Future<ProductPageResult> fetchProductsPage({
    required ProductFilter filter,
    required int page,
    int pageSize = CatalogDefaults.pageSize,
  }) async {
    final predicate = _buildFilterPredicate(filter);

    final countExp = _db.products.id.count();
    final countQuery = _db.selectOnly(_db.products)..addColumns([countExp]);
    if (predicate != null) {
      countQuery.where(predicate);
    }
    final countRow = await countQuery.getSingle();
    final totalCount = countRow.read(countExp) ?? 0;

    final query = _db.select(_db.products);
    if (predicate != null) {
      query.where((_) => predicate);
    }
    query
      ..orderBy([
        (p) => switch (filter.sortBy) {
          ProductSortBy.newest => OrderingTerm.desc(p.createdAt),
          ProductSortBy.oldest => OrderingTerm.asc(p.createdAt),
          ProductSortBy.priceAsc => OrderingTerm.asc(p.price),
          ProductSortBy.priceDesc => OrderingTerm.desc(p.price),
        },
        (p) => OrderingTerm.asc(p.id),
      ])
      ..limit(pageSize, offset: page * pageSize);

    final rows = await query.get();
    final items = rows.map(_mapSummary).toList(growable: false);
    final hasMore = ((page + 1) * pageSize) < totalCount;

    return ProductPageResult(
      items: items,
      totalMatchingCount: totalCount,
      hasMore: hasMore,
    );
  }

  Expression<bool>? _buildFilterPredicate(ProductFilter filter) {
    final conditions = <Expression<bool>>[];
    final normalizedQuery = normalizePersianSearch(filter.query);
    if (normalizedQuery.isNotEmpty) {
      conditions.add(_db.products.normalizedName.contains(normalizedQuery));
    }
    if (filter.categoryIds.isNotEmpty) {
      conditions.add(_db.products.categoryId.isIn(filter.categoryIds));
    }
    if (filter.minPrice != null) {
      conditions.add(_db.products.price.isBiggerOrEqualValue(filter.minPrice!));
    }
    if (filter.maxPrice != null) {
      conditions.add(
        _db.products.price.isSmallerOrEqualValue(filter.maxPrice!),
      );
    }

    if (conditions.isEmpty) return null;
    return conditions.reduce((a, b) => a & b);
  }

  @override
  Future<ProductDetail?> getProductById(int productId) async {
    final row = await (_db.select(
      _db.products,
    )..where((p) => p.id.equals(productId))).getSingleOrNull();
    if (row == null) return null;

    final decodedSpecs = (jsonDecode(row.specsJson) as List<dynamic>)
        .map(
          (e) => ProductSpec(
            label: (e as Map<String, dynamic>)['label'] as String,
            value: e['value'] as String,
          ),
        )
        .toList(growable: false);

    // Deliver all 100-300 product images simultaneously in the product detail payload.
    final images = List<ProductImage>.generate(row.imageCount, (index) {
      final pair = _palettePairs[(row.id + index) % _palettePairs.length];
      final angle = _angleLabels[index % _angleLabels.length];
      return ProductImage(
        productId: row.id,
        index: index,
        angleLabel: angle,
        caption:
            '${row.name} — $angle (تصویر ${index + 1} از ${row.imageCount})',
        primaryColorHex: pair.$1,
        accentColorHex: pair.$2,
      );
    }, growable: false);

    return ProductDetail(
      summary: _mapSummary(row),
      description: row.description,
      specs: decodedSpecs,
      images: images,
    );
  }

  @override
  Future<List<CategoryItem>> getCategories() async {
    final rows = await _db.select(_db.categories).get();
    return rows
        .map(
          (c) => CategoryItem(
            id: c.id,
            title: c.title,
            iconName: c.iconName,
            colorHex: c.colorHex,
          ),
        )
        .toList(growable: false);
  }

  @override
  Future<({int minPrice, int maxPrice})> getPriceBounds() async {
    final minExp = _db.products.price.min();
    final maxExp = _db.products.price.max();
    final row = await (_db.selectOnly(
      _db.products,
    )..addColumns([minExp, maxExp])).getSingle();
    final minVal = row.read(minExp) ?? 0;
    final maxVal = row.read(maxExp) ?? 50000000;
    return (minPrice: minVal, maxPrice: maxVal);
  }

  @override
  Future<int> getTotalProductCount() async {
    final countExp = _db.products.id.count();
    final row = await (_db.selectOnly(
      _db.products,
    )..addColumns([countExp])).getSingle();
    return row.read(countExp) ?? 0;
  }

  @override
  Stream<Set<int>> watchFavoriteIds() {
    final query = _db.select(_db.products)
      ..where((p) => p.isFavorite.equals(true));
    return query.watch().map((rows) => rows.map((r) => r.id).toSet());
  }

  static ProductSummary _mapSummary(Product row) {
    return ProductSummary(
      id: row.id,
      name: row.name,
      price: row.price,
      categoryId: row.categoryId,
      categoryName: row.categoryName,
      stock: row.stock,
      imageCount: row.imageCount,
      createdAt: row.createdAt,
      isFavorite: row.isFavorite,
    );
  }
}
