import 'package:iran_shop_hub/core/design_system/app_motion.dart';
import 'package:iran_shop_hub/core/design_system/product_image_sizes.dart';
import 'package:tabler_icons_next/tabler_icons_next.dart' as tabler;
import 'package:iran_shop_hub/core/design_system/widgets/app_icon.dart';
import 'package:iran_shop_hub/l10n/app_language.dart';
import 'package:iran_shop_hub/core/design_system/app_tokens.dart';
import 'package:iran_shop_hub/core/design_system/widgets/product_image_view.dart';
import 'package:iran_shop_hub/features/products/domain/entities/product_image.dart';
import 'package:material_ui/material_ui.dart';

export '../pages/fullscreen_image_viewer_page.dart';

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
    _pageController = PageController(
      initialPage: widget.selectedIndex,
      viewportFraction: 0.78,
    );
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
      duration: AppMotion.galleryScroll,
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
    final activeImage =
        images[widget.selectedIndex.clamp(0, images.length - 1)];

    return LayoutBuilder(
      builder: (context, constraints) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(
              height: (constraints.maxWidth * 0.54).clamp(146.0, 256.0),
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
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 4),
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
                              targetSize: ProductImageSizes.preview,
                              borderRadius: BorderRadius.circular(AppRadius.md),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm),
              child: Wrap(
                alignment: WrapAlignment.spaceBetween,
                crossAxisAlignment: WrapCrossAlignment.center,
                spacing: AppSpacing.xs,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.sm,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.65),
                      borderRadius: BorderRadius.circular(AppRadius.pill),
                    ),
                    child: Text(
                      context.digits(
                        '${widget.selectedIndex + 1} / ${images.length} • ${activeImage.angleLabel}',
                      ),
                      style: context.textStyles.labelSmall?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  FilledButton.tonalIcon(
                    style: FilledButton.styleFrom(
                      visualDensity: VisualDensity.compact,
                      backgroundColor: Colors.black.withValues(alpha: 0.65),
                      foregroundColor: Colors.white,
                    ),
                    onPressed: () =>
                        widget.onOpenFullscreen(widget.selectedIndex),
                    icon: const AppIcon(tabler.ZoomIn.new, size: 18),
                    label: Text(context.strings.zoom),
                  ),
                  FilledButton.tonalIcon(
                    style: FilledButton.styleFrom(
                      visualDensity: VisualDensity.compact,
                      backgroundColor: Colors.black.withValues(alpha: 0.65),
                      foregroundColor: Colors.white,
                    ),
                    onPressed: widget.onOpenAllGrid,
                    icon: const AppIcon(tabler.LayoutGrid.new, size: 18),
                    label: Text(context.strings.all(images.length)),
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
                    padding: const EdgeInsetsDirectional.only(
                      end: AppSpacing.xs,
                    ),
                    child: GestureDetector(
                      onTap: () {
                        widget.onIndexChanged(index);
                        _pageController.animateToPage(
                          index,
                          duration: AppMotion.galleryScroll,
                          curve: Curves.easeOutCubic,
                        );
                      },
                      child: AnimatedContainer(
                        duration: AppMotion.thumbnailScroll,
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
                          targetSize: ProductImageSizes.thumbnail,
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
      },
    );
  }
}
