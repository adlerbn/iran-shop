import 'package:tabler_icons_next/tabler_icons_next.dart' as tabler;
import 'package:iran_shop_hub/core/design_system/widgets/app_icon.dart';
import 'package:iran_shop_hub/l10n/app_language.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iran_shop_hub/core/design_system/app_tokens.dart';
import 'package:iran_shop_hub/core/design_system/widgets/app_common_widgets.dart';
import 'package:iran_shop_hub/core/utils/persian_text_normalizer.dart';
import 'package:iran_shop_hub/features/notifications/domain/entities/app_notification.dart';
import 'package:iran_shop_hub/features/notifications/presentation/bloc/notifications_bloc.dart';
import 'package:material_ui/material_ui.dart';

class NotificationsPage extends StatelessWidget {
  const NotificationsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          context.strings.notificationCenter,
          style: const TextStyle(fontWeight: FontWeight.w800),
        ),
        actions: [
          TextButton(
            onPressed: () => context
                .read<NotificationsBloc>()
                .add(const NotificationsMarkedAllRead()),
            child: Text(context.strings.markAllAsRead),
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(AppSpacing.sm),
            color: context.colors.surfaceContainerHighest.withValues(alpha: 0.45),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  context.strings.simulateANotification,
                  style: context.textStyles.labelMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: AppSpacing.xs),
                Wrap(
                  spacing: AppSpacing.xs,
                  runSpacing: AppSpacing.xs,
                  children: [
                    FilledButton.tonalIcon(
                      onPressed: () => context.read<NotificationsBloc>().add(
                            const NotificationSimulated(
                              type: NotificationType.product,
                              productId: 25,
                            ),
                          ),
                      icon: const AppIcon(tabler.ShoppingBag.new, size: 16),
                      label: Text(context.strings.productNotification),
                    ),
                    FilledButton.tonalIcon(
                      onPressed: () => context.read<NotificationsBloc>().add(
                            const NotificationSimulated(
                              type: NotificationType.general,
                              topicId: 'flash-sale',
                            ),
                          ),
                      icon: const AppIcon(tabler.Speakerphone.new, size: 16),
                      label: Text(context.strings.generalNotification),
                    ),
                    FilledButton.tonalIcon(
                      onPressed: () => context.read<NotificationsBloc>().add(
                            const NotificationSimulated(
                              type: NotificationType.account,
                            ),
                          ),
                      icon: const AppIcon(tabler.UserCog.new, size: 16),
                      label: Text(context.strings.accountNotification),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Expanded(
            child: BlocBuilder<NotificationsBloc, NotificationsState>(
              builder: (context, state) {
                if (state.isLoading) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (state.items.isEmpty) {
                  return AppEmptyState(
                    icon: tabler.Bell.new,
                    title: context.strings.noNotifications,
                    subtitle:
                        context.strings.useTheButtonsAboveToSimulateA,
                  );
                }

                return ListView.separated(
                  padding: const EdgeInsets.all(AppSpacing.md),
                  itemCount: state.items.length,
                  separatorBuilder: (_, _) =>
                      const SizedBox(height: AppSpacing.xs),
                  itemBuilder: (context, index) {
                    final item = state.items[index];
                    final (icon, typeLabel) = switch (item.type) {
                      NotificationType.product => (
                          tabler.Tag.new,
                          context.strings.productNotification,
                        ),
                      NotificationType.general => (
                          tabler.Speakerphone.new,
                          context.strings.generalNotification,
                        ),
                      NotificationType.account => (
                          tabler.User.new,
                          context.strings.account,
                        ),
                    };

                    return Card(
                      color: item.isRead
                          ? null
                          : context.colors.primaryContainer
                              .withValues(alpha: 0.25),
                      child: ListTile(
                        leading: CircleAvatar(
                          backgroundColor: context.colors.primaryContainer,
                          child: AppIcon(icon, color: context.colors.primary),
                        ),
                        title: Row(
                          children: [
                            Expanded(
                              child: Text(
                                context.digits(item.title),
                                style: const TextStyle(
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                            if (!item.isRead)
                              Container(
                                width: 8,
                                height: 8,
                                decoration: BoxDecoration(
                                  color: context.colors.primary,
                                  shape: BoxShape.circle,
                                ),
                              ),
                          ],
                        ),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const SizedBox(height: 4),
                            Text(context.digits(item.body)),
                            const SizedBox(height: 6),
                            Text(
                              '$typeLabel • ${formatDateShort(item.receivedAt)}',
                              style: context.textStyles.labelSmall?.copyWith(
                                color: context.colors.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                        trailing: const AppIcon(tabler.ChevronRight.new, directional: true),
                        onTap: () => context
                            .read<NotificationsBloc>()
                            .add(NotificationTapped(item)),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
