import 'package:equatable/equatable.dart';
import 'package:iran_shop_hub/features/products/domain/entities/stock_status.dart';

export 'stock_status.dart';

class ProductSummary extends Equatable {
  const ProductSummary({
    required this.id,
    required this.name,
    required this.price,
    required this.categoryId,
    required this.categoryName,
    required this.stock,
    required this.imageCount,
    required this.createdAt,
    required this.isFavorite,
    this.thumbnailUrl,
  });

  final int id;
  final String name;
  final int price;
  final String categoryId;
  final String categoryName;
  final int stock;
  final int imageCount;
  final DateTime createdAt;
  final bool isFavorite;
  final String? thumbnailUrl;

  StockStatus get stockStatus {
    if (stock <= 0) return StockStatus.outOfStock;
    if (stock <= 5) return StockStatus.lowStock;
    return StockStatus.inStock;
  }

  ProductSummary copyWith({
    int? id,
    String? name,
    int? price,
    String? categoryId,
    String? categoryName,
    int? stock,
    int? imageCount,
    DateTime? createdAt,
    bool? isFavorite,
    String? thumbnailUrl,
  }) {
    return ProductSummary(
      id: id ?? this.id,
      name: name ?? this.name,
      price: price ?? this.price,
      categoryId: categoryId ?? this.categoryId,
      categoryName: categoryName ?? this.categoryName,
      stock: stock ?? this.stock,
      imageCount: imageCount ?? this.imageCount,
      createdAt: createdAt ?? this.createdAt,
      isFavorite: isFavorite ?? this.isFavorite,
      thumbnailUrl: thumbnailUrl ?? this.thumbnailUrl,
    );
  }

  @override
  List<Object?> get props => [
        id,
        name,
        price,
        categoryId,
        categoryName,
        stock,
        imageCount,
        createdAt,
        isFavorite,
        thumbnailUrl,
      ];
}
