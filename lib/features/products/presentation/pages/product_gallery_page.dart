import 'package:iran_shop_hub/core/design_system/app_breakpoints.dart';
import 'package:iran_shop_hub/core/design_system/product_image_sizes.dart';
import 'package:iran_shop_hub/l10n/app_language.dart';
import 'package:iran_shop_hub/core/design_system/app_tokens.dart';
import 'package:iran_shop_hub/core/design_system/widgets/product_image_view.dart';
import 'package:iran_shop_hub/features/products/domain/entities/product_image.dart';
import 'package:iran_shop_hub/features/products/presentation/widgets/product_gallery_carousel.dart';
import 'package:material_ui/material_ui.dart';

class ProductGalleryGridPage extends StatelessWidget {
  const ProductGalleryGridPage({
    required this.productId,
    required this.productName,
    required this.categoryId,
    required this.images,
    super.key,
  });

  final int productId;
  final String productName;
  final String categoryId;
  final List<ProductImage> images;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final columns = width >= AppBreakpoints.expandedGallery ? 5 : 3;

    return Scaffold(
      appBar: AppBar(title: Text(context.strings.galleryImages(images.length))),
      body: GridView.builder(
        padding: const EdgeInsets.all(AppSpacing.sm),
        itemCount: images.length,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: columns,
          crossAxisSpacing: AppSpacing.xs,
          mainAxisSpacing: AppSpacing.xs,
        ),
        itemBuilder: (context, index) {
          final img = images[index];
          return InkWell(
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => FullscreenImageViewerPage(
                    productId: productId,
                    categoryId: categoryId,
                    images: images,
                    initialIndex: index,
                  ),
                ),
              );
            },
            child: Stack(
              fit: StackFit.expand,
              children: [
                ProductImageView(
                  productId: productId,
                  categoryId: categoryId,
                  imageIndex: img.index,
                  networkUrl: img.networkUrl,
                  primaryColorHex: img.primaryColorHex,
                  accentColorHex: img.accentColorHex,
                  targetSize: ProductImageSizes.grid,
                  borderRadius: BorderRadius.circular(AppRadius.sm),
                ),
                Positioned(
                  bottom: 4,
                  left: 4,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 5,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.65),
                      borderRadius: BorderRadius.circular(AppRadius.sm),
                    ),
                    child: Text(
                      context.digits('#${index + 1}'),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
