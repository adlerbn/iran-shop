import 'package:iran_shop_hub/l10n/app_language.dart';
import 'package:iran_shop_hub/core/design_system/app_tokens.dart';
import 'package:iran_shop_hub/core/design_system/widgets/product_artwork_provider.dart';
import 'package:iran_shop_hub/core/design_system/widgets/product_image_view.dart';
import 'package:iran_shop_hub/features/products/domain/entities/product_image.dart';
import 'package:material_ui/material_ui.dart';
import 'package:photo_view/photo_view.dart';
import 'package:photo_view/photo_view_gallery.dart';

class ProductGalleryCarousel extends StatefulWidget {
  const ProductGalleryCarousel({
    required this.productId,
    required this.categoryId,
    required this.images,
    required this.selectedIndex,
    required this.onIndexChanged,
    required this.onOpenFullscreen,
    required this.onOpenAllGrid,
    super.key,
  });

  final int productId;
  final String categoryId;
  final List<ProductImage> images;
  final int selectedIndex;
  final ValueChanged<int> onIndexChanged;
  final ValueChanged<int> onOpenFullscreen;
  final VoidCallback onOpenAllGrid;

  @override
  State<ProductGalleryCarousel> createState() => _ProductGalleryCarouselState();
}

class _ProductGalleryCarouselState extends State<ProductGalleryCarousel> {
  late final PageController _pageController;
  late final ScrollController _thumbController;

  static const double _thumbExtent = 74;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: widget.selectedIndex);
    _thumbController = ScrollController();
  }

  @override
  void didUpdateWidget(covariant ProductGalleryCarousel oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.selectedIndex != oldWidget.selectedIndex &&
        _pageController.hasClients &&
        _pageController.page?.round() != widget.selectedIndex) {
      _pageController.jumpToPage(widget.selectedIndex);
      _scrollThumbIntoView(widget.selectedIndex);
    }
  }

  void _scrollThumbIntoView(int index) {
    if (!_thumbController.hasClients) return;
    final viewport = _thumbController.position.viewportDimension;
    final target = (index * _thumbExtent) - (viewport / 2) + (_thumbExtent / 2);
    final clamped = target.clamp(
      0.0,
      _thumbController.position.maxScrollExtent,
    );
    _thumbController.animateTo(
      clamped,
      duration: const Duration(milliseconds: 220),
      curve: Curves.easeOutCubic,
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    _thumbController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final images = widget.images;
    if (images.isEmpty) return const SizedBox.shrink();
    final activeImage = images[widget.selectedIndex.clamp(0, images.length - 1)];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AspectRatio(
          aspectRatio: 1.15,
          child: Stack(
            children: [
              // Lazy PageView.builder renders only active +/- 1 images (safe for 300+ images).
              PageView.builder(
                controller: _pageController,
                itemCount: images.length,
                onPageChanged: (idx) {
                  widget.onIndexChanged(idx);
                  _scrollThumbIntoView(idx);
                },
                itemBuilder: (context, index) {
                  final img = images[index];
                  return GestureDetector(
                    onTap: () => widget.onOpenFullscreen(index),
                    child: Hero(
                      tag: index == 0
                          ? 'product-hero-${widget.productId}'
                          : 'product-img-${widget.productId}-$index',
                      child: ProductImageView(
                        productId: widget.productId,
                        categoryId: widget.categoryId,
                        imageIndex: img.index,
                        networkUrl: img.networkUrl,
                        primaryColorHex: img.primaryColorHex,
                        accentColorHex: img.accentColorHex,
                        targetSize: 640,
                      ),
                    ),
                  );
                },
              ),
              Positioned(
                bottom: AppSpacing.sm,
                right: AppSpacing.sm,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.sm,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.65),
                    borderRadius: BorderRadius.circular(AppRadius.pill),
                  ),
                  child: Text(
                    '${widget.selectedIndex + 1} / ${images.length} • ${activeImage.angleLabel}',
                    style: context.textStyles.labelSmall?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              Positioned(
                bottom: AppSpacing.sm,
                left: AppSpacing.sm,
                child: Row(
                  children: [
                    FilledButton.tonalIcon(
                      style: FilledButton.styleFrom(
                        visualDensity: VisualDensity.compact,
                        backgroundColor: Colors.black.withValues(alpha: 0.65),
                        foregroundColor: Colors.white,
                      ),
                      onPressed: () =>
                          widget.onOpenFullscreen(widget.selectedIndex),
                      icon: const Icon(Icons.zoom_in_rounded, size: 18),
                      label: Text(context.strings.zoom),
                    ),
                    const SizedBox(width: AppSpacing.xs),
                    FilledButton.tonalIcon(
                      style: FilledButton.styleFrom(
                        visualDensity: VisualDensity.compact,
                        backgroundColor: Colors.black.withValues(alpha: 0.65),
                        foregroundColor: Colors.white,
                      ),
                      onPressed: widget.onOpenAllGrid,
                      icon: const Icon(Icons.grid_view_rounded, size: 18),
                      label: Text(context.strings.all(images.length)),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        SizedBox(
          height: 68,
          child: ListView.builder(
            controller: _thumbController,
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
            itemExtent: _thumbExtent,
            itemCount: images.length,
            itemBuilder: (context, index) {
              final img = images[index];
              final isSelected = index == widget.selectedIndex;
              return Padding(
                padding: const EdgeInsetsDirectional.only(end: AppSpacing.xs),
                child: GestureDetector(
                  onTap: () {
                    widget.onIndexChanged(index);
                    _pageController.animateToPage(
                      index,
                      duration: const Duration(milliseconds: 220),
                      curve: Curves.easeOutCubic,
                    );
                  },
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 160),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(AppRadius.sm),
                      border: Border.all(
                        color: isSelected
                            ? context.colors.primary
                            : context.semanticColors.cardBorder,
                        width: isSelected ? 2.5 : 1,
                      ),
                    ),
                    child: ProductImageView(
                      productId: widget.productId,
                      categoryId: widget.categoryId,
                      imageIndex: img.index,
                      networkUrl: img.networkUrl,
                      primaryColorHex: img.primaryColorHex,
                      accentColorHex: img.accentColorHex,
                      targetSize: 128,
                      borderRadius: BorderRadius.circular(AppRadius.sm - 2),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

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
          context.strings.imagePosition(_currentIndex + 1, widget.images.length),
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
                  targetWidth: 1100,
                  targetHeight: 1100,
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
