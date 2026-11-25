import 'package:equatable/equatable.dart';
import 'package:iran_shop_hub/features/products/domain/entities/product_image.dart';
import 'package:iran_shop_hub/features/products/domain/entities/product_summary.dart';

class ProductSpec extends Equatable {
  const ProductSpec({required this.label, required this.value});

  final String label;
  final String value;

  @override
  List<Object?> get props => [label, value];
}

class ProductDetail extends Equatable {
  const ProductDetail({
    required this.summary,
    required this.description,
    required this.specs,
    required this.images,
  });

  final ProductSummary summary;
  final String description;
  final List<ProductSpec> specs;
  final List<ProductImage> images;

  ProductDetail copyWith({
    ProductSummary? summary,
    String? description,
    List<ProductSpec>? specs,
    List<ProductImage>? images,
  }) {
    return ProductDetail(
      summary: summary ?? this.summary,
      description: description ?? this.description,
      specs: specs ?? this.specs,
      images: images ?? this.images,
    );
  }

  @override
  List<Object?> get props => [summary, description, specs, images];
}
