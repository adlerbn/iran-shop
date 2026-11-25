import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:iran_shop_hub/core/design_system/app_tokens.dart';
import 'package:iran_shop_hub/core/utils/persian_text_normalizer.dart';
import 'package:iran_shop_hub/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:iran_shop_hub/features/cart/presentation/bloc/cart_bloc.dart';
import 'package:iran_shop_hub/features/favorites/presentation/bloc/favorites_cubit.dart';
import 'package:iran_shop_hub/features/notifications/presentation/bloc/notifications_bloc.dart';
import 'package:material_ui/material_ui.dart';

class AccountPage extends StatelessWidget {
  const AccountPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'حساب کاربری',
          style: TextStyle(fontWeight: FontWeight.w800),
        ),
      ),
      body: BlocBuilder<AuthBloc, AuthState>(
        builder: (context, state) {
          if (state.status == AuthStatus.loading ||
              state.status == AuthStatus.initial) {
            return const Center(child: CircularProgressIndicator());
          }

          final user = state.user;
          return ListView(
            padding: const EdgeInsets.all(AppSpacing.md),
            children: [
              if (user == null)
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(AppSpacing.lg),
                    child: Column(
                      children: [
                        CircleAvatar(
                          radius: 34,
                          backgroundColor: context.colors.primaryContainer,
                          child: Icon(
                            Icons.person_outline_rounded,
                            size: 36,
                            color: context.colors.primary,
                          ),
                        ),
                        const SizedBox(height: AppSpacing.md),
                        Text(
                          'وارد حساب کاربری شوید',
                          style: context.textStyles.titleMedium?.copyWith(
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: AppSpacing.xs),
                        Text(
                          'برای مدیریت پروفایل و مشاهده اطلاعات حساب خود وارد شوید. وضعیت ورود پس از بستن برنامه حفظ می‌شود.',
                          style: context.textStyles.bodyMedium?.copyWith(
                            color: context.colors.onSurfaceVariant,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: AppSpacing.md),
                        SizedBox(
                          width: double.infinity,
                          child: FilledButton.icon(
                            onPressed: () => context.push('/login'),
                            icon: const Icon(Icons.login_rounded),
                            label: const Text('ورود به حساب کاربری'),
                          ),
                        ),
                      ],
                    ),
                  ),
                )
              else
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(AppSpacing.lg),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Row(
                          children: [
                            CircleAvatar(
                              radius: 30,
                              backgroundColor: context.colors.primaryContainer,
                              child: Text(
                                user.fullName.characters.first,
                                style: context.textStyles.headlineSmall?.copyWith(
                                  color: context.colors.primary,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ),
                            const SizedBox(width: AppSpacing.md),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    user.fullName,
                                    style:
                                        context.textStyles.titleLarge?.copyWith(
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Chip(
                                    label: Text(user.tierLabel),
                                    visualDensity: VisualDensity.compact,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const Divider(height: AppSpacing.lg),
                        _ProfileRow(label: 'ایمیل', value: user.email),
                        _ProfileRow(label: 'شماره تماس', value: user.phone),
                        _ProfileRow(
                          label: 'عضویت از تاریخ',
                          value: formatDateShort(user.memberSince),
                        ),
                        const SizedBox(height: AppSpacing.md),
                        OutlinedButton.icon(
                          style: OutlinedButton.styleFrom(
                            foregroundColor: context.colors.error,
                          ),
                          onPressed: () => context
                              .read<AuthBloc>()
                              .add(const AuthLogoutRequested()),
                          icon: const Icon(Icons.logout_rounded),
                          label: const Text('خروج از حساب کاربری'),
                        ),
                      ],
                    ),
                  ),
                ),
              const SizedBox(height: AppSpacing.md),
              Card(
                child: Column(
                  children: [
                    BlocSelector<FavoritesCubit, FavoritesState, int>(
                      selector: (s) => s.items.length,
                      builder: (context, favCount) => ListTile(
                        leading: const Icon(Icons.favorite_outline_rounded),
                        title: const Text('لیست علاقه‌مندی‌ها'),
                        trailing: Text('$favCount کالا'),
                        onTap: () => context.go('/favorites'),
                      ),
                    ),
                    const Divider(height: 1),
                    BlocSelector<CartBloc, CartState, int>(
                      selector: (s) => s.totalItemsCount,
                      builder: (context, cartCount) => ListTile(
                        leading: const Icon(Icons.shopping_cart_outlined),
                        title: const Text('سبد خرید من'),
                        trailing: Text('$cartCount عدد'),
                        onTap: () => context.go('/cart'),
                      ),
                    ),
                    const Divider(height: 1),
                    BlocSelector<NotificationsBloc, NotificationsState, int>(
                      selector: (s) => s.unreadCount,
                      builder: (context, unread) => ListTile(
                        leading: const Icon(Icons.notifications_outlined),
                        title: const Text('اعلان‌های دریافتی'),
                        trailing: Text(
                          unread > 0 ? '$unread خوانده‌نشده' : 'مشاهده',
                        ),
                        onTap: () => context.push('/notifications'),
                      ),
                    ),
                    const Divider(height: 1),
                    ListTile(
                      leading: const Icon(Icons.bug_report_outlined),
                      title: const Text(
                        'گزارش رویدادهای Firebase، خطاها و تست دیپ‌لینک',
                      ),
                      trailing: const Icon(Icons.chevron_right_rounded),
                      onTap: () => context.push('/diagnostics'),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _ProfileRow extends StatelessWidget {
  const _ProfileRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: context.textStyles.bodyMedium?.copyWith(
              color: context.colors.onSurfaceVariant,
            ),
          ),
          Text(
            value,
            style: context.textStyles.bodyMedium?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
