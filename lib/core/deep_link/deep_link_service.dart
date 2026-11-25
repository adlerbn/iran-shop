import 'dart:async';

import 'package:app_links/app_links.dart';
import 'package:flutter/foundation.dart';

class DeepLinkService {
  DeepLinkService({AppLinks? appLinks}) : _appLinks = appLinks ?? AppLinks();

  final AppLinks _appLinks;
  StreamSubscription<Uri>? _subscription;

  /// Converts an incoming deep link URI (custom scheme or https) into an internal GoRouter path.
  static String? parseUriToRoute(Uri uri) {
    final segments = <String>[
      if (uri.scheme != 'http' && uri.scheme != 'https' && uri.host.isNotEmpty)
        uri.host,
      ...uri.pathSegments.where((s) => s.isNotEmpty),
    ];

    if (segments.isEmpty) {
      return '/products';
    }

    final head = segments.first.toLowerCase();
    switch (head) {
      case 'product':
      case 'products':
        if (segments.length >= 2) {
          final id = int.tryParse(segments[1]);
          if (id != null && id > 0) {
            return '/products/$id';
          }
        }
        return '/products';
      case 'favorites':
        return '/favorites';
      case 'cart':
        return '/cart';
      case 'account':
        return '/account';
      case 'notifications':
        return '/notifications';
      case 'promo':
      case 'topic':
        final topicId = segments.length >= 2 ? segments[1] : 'autumn-festival';
        return '/promo/$topicId';
      case 'diagnostics':
        return '/diagnostics';
      default:
        return '/products';
    }
  }

  Future<String?> getInitialRoute() async {
    try {
      final initialUri = await _appLinks.getInitialLink();
      if (initialUri == null) return null;
      return parseUriToRoute(initialUri);
    } catch (e) {
      debugPrint('DeepLink getInitialLink skipped: $e');
      return null;
    }
  }

  void listen(void Function(String route) onRoute) {
    _subscription?.cancel();
    _subscription = _appLinks.uriLinkStream.listen(
      (uri) {
        final route = parseUriToRoute(uri);
        if (route != null) {
          onRoute(route);
        }
      },
      onError: (Object e) => debugPrint('DeepLink stream error: $e'),
    );
  }

  void dispose() {
    _subscription?.cancel();
  }
}
