import 'package:equatable/equatable.dart';

class ProductImage extends Equatable {
  const ProductImage({
    required this.productId,
    required this.index,
    required this.angleLabel,
    required this.caption,
    required this.primaryColorHex,
    required this.accentColorHex,
    this.networkUrl,
  });

  final int productId;
  final int index;
  final String angleLabel;
  final String caption;
  final int primaryColorHex;
  final int accentColorHex;
  final String? networkUrl;

  @override
  List<Object?> get props => [
        productId,
        index,
        angleLabel,
        caption,
        primaryColorHex,
        accentColorHex,
        networkUrl,
      ];
}
