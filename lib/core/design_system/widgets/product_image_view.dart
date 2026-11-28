import 'package:iran_shop_hub/core/design_system/app_motion.dart';
import 'package:iran_shop_hub/core/design_system/product_image_sizes.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:iran_shop_hub/core/design_system/widgets/product_artwork_provider.dart';
import 'package:material_ui/material_ui.dart';

class ProductImageView extends StatelessWidget {
  const ProductImageView({
    required this.productId,
    required this.categoryId,
    this.imageIndex = 0,
    this.networkUrl,
    this.primaryColorHex,
    this.accentColorHex,
    this.targetSize = ProductImageSizes.fallback,
    this.fit = BoxFit.cover,
    this.borderRadius = BorderRadius.zero,
    super.key,
  });

  final int productId;
  final String categoryId;
  final int imageIndex;
  final String? networkUrl;
  final int? primaryColorHex;
  final int? accentColorHex;
  final int targetSize;
  final BoxFit fit;
  final BorderRadius borderRadius;

  @override
  Widget build(BuildContext context) {
    final artwork = ProductArtworkProvider(
      productId: productId,
      imageIndex: imageIndex,
      categoryId: categoryId,
      targetWidth: targetSize,
      targetHeight: targetSize,
      primaryColorHex: primaryColorHex,
      accentColorHex: accentColorHex,
    );

    final imageWidget = (networkUrl != null && networkUrl!.isNotEmpty)
        ? CachedNetworkImage(
            imageUrl: networkUrl!,
            fit: fit,
            memCacheWidth: targetSize,
            memCacheHeight: targetSize,
            fadeInDuration: AppMotion.imageFade,
            placeholder: (_, _) => Image(image: artwork, fit: fit),
            errorWidget: (_, _, _) => Image(image: artwork, fit: fit),
          )
        : Image(image: artwork, fit: fit, gaplessPlayback: true);

    return RepaintBoundary(
      child: ClipRRect(borderRadius: borderRadius, child: imageWidget),
    );
  }
}
