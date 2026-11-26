import 'package:tabler_icons_next/tabler_icons_next.dart' as tabler;
import 'package:iran_shop_hub/core/design_system/widgets/app_icon.dart';
import 'package:iran_shop_hub/l10n/app_language.dart';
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
          context.strings.todaySFlashSale,
          context.strings.limitedStockProductsWithSameDayShipping,
        ),
      _ => (
          context.strings.iranShopAutumnFestival,
          context.strings.exploreElectronicsHomeGoodsSportsAndTools,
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
                  const AppIcon(
                    tabler.Speakerphone.new,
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
                  Chip(label: Text(context.strings.campaignCode(topicId))),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            FilledButton.icon(
              onPressed: () => context.go('/products'),
              icon: const AppIcon(tabler.BuildingStore.new),
              label: Text(context.strings.browseStoreProducts),
            ),
          ],
        ),
      ),
    );
  }
}
