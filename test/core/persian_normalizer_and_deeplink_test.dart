import 'dart:ui';
import 'package:flutter_test/flutter_test.dart';
import 'package:iran_shop_hub/core/deep_link/deep_link_service.dart';
import 'package:iran_shop_hub/core/utils/persian_text_normalizer.dart';
import 'package:iran_shop_hub/features/notifications/data/services/push_notification_service.dart';
import 'package:iran_shop_hub/features/notifications/domain/entities/app_notification.dart';

void main() {
  group('Persian text normalizer & formatting', () {
    test('normalizes Arabic Yeh/Kaf and collapses whitespace', () {
      expect(
        normalizePersianSearch('  كيف   يحيى  آزمایشی  '),
        'کیف یحیی ازمایشی',
      );
    });

    test('formats Nowruz and the preceding leap day in Persian', () {
      expect(formatDateShort(DateTime(2025, 3, 20)), '۱۴۰۳/۱۲/۳۰');
      expect(formatDateShort(DateTime(2025, 3, 21)), '۱۴۰۴/۰۱/۰۱');
      expect(formatDateShort(DateTime(2025, 3, 21), locale: const Locale('en')), '2025/03/21');
    });

    test('formats Toman prices with thousand separators', () {
      expect(formatPriceToman(1250000), '۱٬۲۵۰٬۰۰۰ تومان');
    });
  });

  group('DeepLinkService.parseUriToRoute', () {
    test('parses custom scheme product link', () {
      expect(
        DeepLinkService.parseUriToRoute(Uri.parse('iranshop://product/42')),
        '/products/42',
      );
    });

    test('parses https App Link product route', () {
      expect(
        DeepLinkService.parseUriToRoute(
          Uri.parse('https://iranshop.hub/product/105'),
        ),
        '/products/105',
      );
    });

    test('parses cart, favorites, account, notifications, and promo routes', () {
      expect(
        DeepLinkService.parseUriToRoute(Uri.parse('iranshop://cart')),
        '/cart',
      );
      expect(
        DeepLinkService.parseUriToRoute(Uri.parse('iranshop://favorites')),
        '/favorites',
      );
      expect(
        DeepLinkService.parseUriToRoute(Uri.parse('iranshop://account')),
        '/account',
      );
      expect(
        DeepLinkService.parseUriToRoute(Uri.parse('iranshop://notifications')),
        '/notifications',
      );
      expect(
        DeepLinkService.parseUriToRoute(
          Uri.parse('https://iranshop.hub/promo/flash-sale'),
        ),
        '/promo/flash-sale',
      );
    });
  });

  group('PushNotificationService.routeForNotification', () {
    test('routes product, general, and account notifications accurately', () {
      final now = DateTime(2026, 11, 25);
      expect(
        PushNotificationService.routeForNotification(
          AppNotification(
            id: '1',
            title: 'p',
            body: 'b',
            type: NotificationType.product,
            receivedAt: now,
            isRead: false,
            productId: 77,
          ),
        ),
        '/products/77',
      );
      expect(
        PushNotificationService.routeForNotification(
          AppNotification(
            id: '2',
            title: 'g',
            body: 'b',
            type: NotificationType.general,
            receivedAt: now,
            isRead: false,
            topicId: 'winter-deal',
          ),
        ),
        '/promo/winter-deal',
      );
      expect(
        PushNotificationService.routeForNotification(
          AppNotification(
            id: '3',
            title: 'a',
            body: 'b',
            type: NotificationType.account,
            receivedAt: now,
            isRead: false,
          ),
        ),
        '/account',
      );
    });
  });
}
