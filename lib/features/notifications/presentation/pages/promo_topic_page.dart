import 'package:go_router/go_router.dart';
import 'package:iran_shop_hub/core/design_system/app_tokens.dart';
import 'package:material_ui/material_ui.dart';

class PromoTopicPage extends StatelessWidget {
  const PromoTopicPage({required this.topicId, super.key});

  final String topicId;

  @override
  Widget build(BuildContext context) {
    final (title, subtitle) = switch (topicId) {
      'flash-sale' => (
          'فروش شگفت‌انگیز امروز',
          'محصولات منتخب با موجودی محدود و ارسال همان‌روز در این کمپین قرار دارند.',
        ),
      _ => (
          'جشنواره پاییزی ایران‌شاپ',
          'بهترین کالاهای دیجیتال، خانه و آشپزخانه، ورزش و ابزار با بررسی تخصصی و گالری کامل.',
        ),
    };

    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              padding: const EdgeInsets.all(AppSpacing.xl),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(AppRadius.lg),
                gradient: LinearGradient(
                  colors: [
                    context.colors.primary,
                    context.colors.tertiary,
                  ],
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(
                    Icons.campaign_rounded,
                    color: Colors.white,
                    size: 40,
                  ),
                  const SizedBox(height: AppSpacing.md),
                  Text(
                    title,
                    style: context.textStyles.headlineSmall?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    subtitle,
                    style: context.textStyles.bodyMedium?.copyWith(
                      color: Colors.white.withValues(alpha: 0.9),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  Chip(label: Text('کد کمپین: $topicId')),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            FilledButton.icon(
              onPressed: () => context.go('/products'),
              icon: const Icon(Icons.storefront_rounded),
              label: const Text('مشاهده محصولات فروشگاه'),
            ),
          ],
        ),
      ),
    );
  }
}
