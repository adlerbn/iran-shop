import 'package:iran_shop_hub/core/router/open_link_destination.dart';
import 'package:iran_shop_hub/l10n/app_language.dart';
import 'package:iran_shop_hub/l10n/app_localizations.dart';
import 'dart:async';

import 'package:cupertino_ui/cupertino_ui.dart' show GlobalCupertinoLocalizations;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:go_router/go_router.dart';
import 'package:iran_shop_hub/core/deep_link/deep_link_service.dart';
import 'package:iran_shop_hub/core/design_system/app_theme.dart';
import 'package:iran_shop_hub/core/di/service_locator.dart';
import 'package:iran_shop_hub/core/router/app_router.dart';
import 'package:iran_shop_hub/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:iran_shop_hub/features/cart/presentation/bloc/cart_bloc.dart';
import 'package:iran_shop_hub/features/favorites/presentation/bloc/favorites_cubit.dart';
import 'package:iran_shop_hub/features/notifications/domain/services/notification_service.dart';
import 'package:iran_shop_hub/features/notifications/presentation/bloc/notifications_bloc.dart';
import 'package:iran_shop_hub/features/products/presentation/bloc/product_list_bloc.dart';
import 'package:iran_shop_hub/features/products/presentation/bloc/product_list_event.dart';
import 'package:material_ui/material_ui.dart';

class IranShopHubApp extends StatefulWidget {
  const IranShopHubApp({this.initialRoute, super.key});

  final String? initialRoute;

  @override
  State<IranShopHubApp> createState() => _IranShopHubAppState();
}

class _IranShopHubAppState extends State<IranShopHubApp> {
  late final GoRouter _router;
  late final DeepLinkService _deepLinks;
  StreamSubscription<String>? _notifNavSub;

  @override
  void initState() {
    super.initState();
    _router = createAppRouter(initialLocation: widget.initialRoute ?? '/products');

    _deepLinks = getIt<DeepLinkService>();
    _deepLinks.listen((route) {
      _router.go(route);
    });

    _notifNavSub = getIt<NotificationService>().navigationRoutes.listen((route) {
      openLinkDestination(_router, route);
    });
  }

  @override
  void dispose() {
    _deepLinks.dispose();
    _notifNavSub?.cancel();
    _router.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => getIt<ProductListBloc>()
            ..add(const ProductListStarted()),
        ),
        BlocProvider(
          create: (_) => getIt<FavoritesCubit>(),
        ),
        BlocProvider(
          create: (_) => getIt<CartBloc>()..add(const CartStarted()),
        ),
        BlocProvider(
          create: (_) => getIt<AuthBloc>()..add(const AuthSessionChecked()),
        ),
        BlocProvider(
          create: (_) =>
              getIt<NotificationsBloc>()..add(const NotificationsStarted()),
        ),
      ],
      child: ValueListenableBuilder<Locale>(
        valueListenable: appLanguage,
        builder: (context, locale, _) => MaterialApp.router(
        title: appLanguage.strings.iranShopHub,
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light(),
        darkTheme: AppTheme.dark(),
        locale: locale,
        supportedLocales: const [
          Locale('fa', 'IR'),
          Locale('en', 'US'),
        ],
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        routerConfig: _router,
        builder: (context, child) {
          return BlocListener<CartBloc, CartState>(
            listenWhen: (prev, curr) =>
                curr.feedbackId != prev.feedbackId &&
                curr.feedbackMessage != null,
            listener: (context, state) {
              ScaffoldMessenger.of(context)
                ..hideCurrentSnackBar()
                ..showSnackBar(
                  SnackBar(
                    behavior: SnackBarBehavior.floating,
                    backgroundColor: state.feedbackIsError
                        ? Theme.of(context).colorScheme.error
                        : null,
                    content: Text(state.feedbackMessage!),
                    action: !state.feedbackIsError && _router.state.uri.path.startsWith('/products/')
                      ? SnackBarAction(label: context.strings.viewCart, onPressed: () => _router.go('/cart'))
                      : null,
                    duration: const Duration(seconds: 3),
                  ),
                );
            },
            child: child ?? const SizedBox.shrink(),
          );
        },
      ),
      ),
    );
  }
}
