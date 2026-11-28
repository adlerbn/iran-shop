import 'package:iran_shop_hub/core/design_system/widgets/tab_header.dart';
import 'package:tabler_icons_next/tabler_icons_next.dart' as tabler;
import 'package:iran_shop_hub/core/design_system/widgets/app_icon.dart';
import 'package:iran_shop_hub/features/auth/presentation/widgets/profile_row.dart';
import 'package:iran_shop_hub/l10n/app_language.dart';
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
    final subtitle = context.select<AuthBloc, String?>(
      (bloc) => bloc.state.user?.fullName,
    );
    final header = TabHeader(
      subtitle: subtitle ?? context.strings.accountSignIn,
      actions: [
        PopupMenuButton<Locale>(
          icon: const AppIcon(tabler.Language.new),
          onSelected: appLanguage.select,
          itemBuilder: (_) => const [
            PopupMenuItem(value: Locale('fa', 'IR'), child: Text('فارسی')),
            PopupMenuItem(value: Locale('en', 'US'), child: Text('English')),
          ],
        ),
      ],
      title: context.strings.account,
    );
    return Scaffold(
      body: BlocBuilder<AuthBloc, AuthState>(
        builder: (context, state) {
          if (state.status == AuthStatus.loading ||
              state.status == AuthStatus.initial) {
            return CustomScrollView(
              slivers: [
                header,
                const SliverFillRemaining(
                  child: Center(child: CircularProgressIndicator()),
                ),
              ],
            );
          }

          final user = state.user;
          return CustomScrollView(
            slivers: [
              header,
              SliverPadding(
                padding: const EdgeInsets.all(AppSpacing.md),
                sliver: SliverList.list(
                  children: [
                    if (user == null)
                      Card(
                        child: Padding(
                          padding: const EdgeInsets.all(AppSpacing.lg),
                          child: Column(
                            children: [
                              CircleAvatar(
                                radius: 34,
                                backgroundColor:
                                    context.colors.primaryContainer,
                                child: AppIcon(
                                  tabler.User.new,
                                  size: 36,
                                  color: context.colors.primary,
                                ),
                              ),
                              const SizedBox(height: AppSpacing.md),
                              Text(
                                context.strings.signInToYourAccount,
                                style: context.textStyles.titleMedium?.copyWith(
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              const SizedBox(height: AppSpacing.xs),
                              Text(
                                context.strings.signInToManageYourProfileAnd,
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
                                  icon: const AppIcon(
                                    tabler.Login.new,
                                    directional: true,
                                  ),
                                  label: Text(context.strings.accountSignIn),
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
                                    backgroundColor:
                                        context.colors.primaryContainer,
                                    child: Text(
                                      user.fullName.characters.first,
                                      style: context.textStyles.headlineSmall
                                          ?.copyWith(
                                            color: context.colors.primary,
                                            fontWeight: FontWeight.w800,
                                          ),
                                    ),
                                  ),
                                  const SizedBox(width: AppSpacing.md),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          user.fullName,
                                          style: context.textStyles.titleLarge
                                              ?.copyWith(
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
                              ProfileRow(
                                label: context.strings.email,
                                value: user.email,
                              ),
                              ProfileRow(
                                label: context.strings.phoneNumber,
                                value: context.digits(user.phone),
                              ),
                              ProfileRow(
                                label: context.strings.memberSince,
                                value: formatDateShort(user.memberSince),
                              ),
                              const SizedBox(height: AppSpacing.md),
                              OutlinedButton.icon(
                                style: OutlinedButton.styleFrom(
                                  foregroundColor: context.colors.error,
                                ),
                                onPressed: () => context.read<AuthBloc>().add(
                                  const AuthLogoutRequested(),
                                ),
                                icon: const AppIcon(
                                  tabler.Logout.new,
                                  directional: true,
                                ),
                                label: Text(context.strings.signOut),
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
                              leading: const AppIcon(tabler.Heart.new),
                              title: Text(context.strings.favoriteProducts),
                              trailing: Text(
                                context.strings.products(favCount),
                              ),
                              onTap: () => context.go('/favorites'),
                            ),
                          ),
                          const Divider(height: 1),
                          BlocSelector<CartBloc, CartState, int>(
                            selector: (s) => s.totalItemsCount,
                            builder: (context, cartCount) => ListTile(
                              leading: const AppIcon(tabler.ShoppingCart.new),
                              title: Text(context.strings.myCart),
                              trailing: Text(context.strings.items(cartCount)),
                              onTap: () => context.go('/cart'),
                            ),
                          ),
                          const Divider(height: 1),
                          BlocSelector<
                            NotificationsBloc,
                            NotificationsState,
                            int
                          >(
                            selector: (s) => s.unreadCount,
                            builder: (context, unread) => ListTile(
                              leading: const AppIcon(tabler.Bell.new),
                              title: Text(
                                context.strings.receivedNotifications,
                              ),
                              trailing: Text(
                                unread > 0
                                    ? context.strings.unread(unread)
                                    : context.strings.view,
                              ),
                              onTap: () => context.push('/notifications'),
                            ),
                          ),
                          const Divider(height: 1),
                          ListTile(
                            leading: const AppIcon(tabler.Bug.new),
                            title: Text(
                              context.strings.firebaseEventsErrorsAndDeepLinks,
                            ),
                            trailing: const AppIcon(
                              tabler.ChevronRight.new,
                              directional: true,
                            ),
                            onTap: () => context.push('/diagnostics'),
                          ),
                        ],
                      ),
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
