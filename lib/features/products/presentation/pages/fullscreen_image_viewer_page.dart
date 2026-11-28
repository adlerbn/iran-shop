import 'package:iran_shop_hub/core/design_system/product_image_sizes.dart';
import 'package:iran_shop_hub/l10n/app_language.dart';
import 'package:iran_shop_hub/core/design_system/app_tokens.dart';
import 'package:iran_shop_hub/core/design_system/widgets/product_artwork_provider.dart';
import 'package:iran_shop_hub/features/products/domain/entities/product_image.dart';
import 'package:material_ui/material_ui.dart';
import 'package:photo_view/photo_view.dart';
import 'package:photo_view/photo_view_gallery.dart';

class FullscreenImageViewerPage extends StatefulWidget {
  const FullscreenImageViewerPage({
    required this.productId,
    required this.categoryId,
    required this.images,
    required this.initialIndex,
    super.key,
  });

  final int productId;
  final String categoryId;
  final List<ProductImage> images;
  final int initialIndex;

  @override
  State<FullscreenImageViewerPage> createState() =>
      _FullscreenImageViewerPageState();
}

class _FullscreenImageViewerPageState extends State<FullscreenImageViewerPage> {
  late final PageController _controller;
  late int _currentIndex;

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex;
    _controller = PageController(initialPage: widget.initialIndex);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final active = widget.images[_currentIndex];
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        title: Text(
          context.strings.imagePosition(
            _currentIndex + 1,
            widget.images.length,
          ),
        ),
      ),
      body: Stack(
        children: [
          PhotoViewGallery.builder(
            pageController: _controller,
            itemCount: widget.images.length,
            onPageChanged: (idx) => setState(() => _currentIndex = idx),
            builder: (context, index) {
              final img = widget.images[index];
              return PhotoViewGalleryPageOptions(
                imageProvider: ProductArtworkProvider(
                  productId: widget.productId,
                  imageIndex: img.index,
                  categoryId: widget.categoryId,
                  targetWidth: ProductImageSizes.fullscreen,
                  targetHeight: ProductImageSizes.fullscreen,
                  primaryColorHex: img.primaryColorHex,
                  accentColorHex: img.accentColorHex,
                ),
                minScale: PhotoViewComputedScale.contained,
                maxScale: PhotoViewComputedScale.covered * 3,
              );
            },
          ),
          Positioned(
            bottom: AppSpacing.lg,
            left: AppSpacing.md,
            right: AppSpacing.md,
            child: SafeArea(
              child: Container(
                padding: const EdgeInsets.all(AppSpacing.sm),
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.65),
                  borderRadius: BorderRadius.circular(AppRadius.md),
                ),
                child: Text(
                  active.caption,
                  style: const TextStyle(color: Colors.white),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
