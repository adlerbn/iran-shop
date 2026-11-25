import 'dart:convert';
import 'dart:isolate';

import 'package:injectable/injectable.dart';
import 'package:drift/drift.dart';
import 'package:iran_shop_hub/core/database/app_database.dart';
import 'package:iran_shop_hub/core/utils/persian_text_normalizer.dart';

class SeedBatchPayload {
  const SeedBatchPayload({
    required this.categories,
    required this.products,
    required this.notifications,
  });

  final List<CategoriesCompanion> categories;
  final List<ProductsCompanion> products;
  final List<NotificationsCompanion> notifications;
}

@singleton
class CatalogSeeder {
  CatalogSeeder(this._db);

  final AppDatabase _db;

  static const int totalSeedProducts = 10500;

  /// Ensures the local catalog has 10,500+ products without blocking the UI thread.
  Future<bool> seedIfNeeded() async {
    final existingCountExpr = _db.products.id.count();
    final row = await (_db.selectOnly(_db.products)..addColumns([existingCountExpr]))
        .getSingle();
    final existingCount = row.read(existingCountExpr) ?? 0;
    if (existingCount >= 10000) {
      return false;
    }

    // Generate all 10,500 records inside a background Isolate so frame rendering stays 60/120fps.
    final payload = await Isolate.run(_buildSeedPayload);

    await _db.transaction(() async {
      await _db.batch((batch) {
        batch.insertAll(
          _db.categories,
          payload.categories,
          mode: InsertMode.insertOrReplace,
        );
      });

      // Insert in 500-row chunks inside one SQLite transaction for peak write throughput.
      const chunkSize = 500;
      for (var i = 0; i < payload.products.length; i += chunkSize) {
        final end = (i + chunkSize < payload.products.length)
            ? i + chunkSize
            : payload.products.length;
        final slice = payload.products.sublist(i, end);
        await _db.batch((batch) {
          batch.insertAll(
            _db.products,
            slice,
            mode: InsertMode.insertOrReplace,
          );
        });
      }

      await _db.batch((batch) {
        batch.insertAll(
          _db.notifications,
          payload.notifications,
          mode: InsertMode.insertOrIgnore,
        );
      });
    });

    return true;
  }

  static SeedBatchPayload _buildSeedPayload() {
    const categoryTemplates = [
      ('electronics', 'کالای دیجیتال', 'devices', 0xFF0F766E),
      ('home', 'خانه و آشپزخانه', 'home', 0xFFD97706),
      ('fashion', 'مد و پوشاک', 'checkroom', 0xFF7C3AED),
      ('beauty', 'زیبایی و سلامت', 'spa', 0xFFDB2777),
      ('sports', 'ورزش و سفر', 'fitness_center', 0xFF0284C7),
      ('books', 'کتاب و لوازم‌التحریر', 'menu_book', 0xFF059669),
      ('tools', 'ابزار و تجهیزات', 'build', 0xFF475569),
      ('gaming', 'گیمینگ و سرگرمی', 'sports_esports', 0xFF4F46E5),
    ];

    const brands = [
      'نوآور',
      'پارس‌تک',
      'آذرخش',
      'سپهر',
      'الماس',
      'نگین',
      'کیان',
      'آریا',
      'ویرا',
      'تندیس',
    ];

    const productBases = {
      'electronics': [
        'هدفون بی‌سیم نویزکنسلینگ',
        'ساعت هوشمند AMOLED',
        'پاوربانک فست‌شارژ ۲۰۰۰۰',
        'اسپیکر بلوتوثی ضدآب',
        'کیبورد مکانیکال وایرلس',
        'ماوس ارگونومیک حرفه‌ای',
      ],
      'home': [
        'اسپرسوساز نیمه‌صنعتی',
        'هواپز دیجیتال ۶ لیتری',
        'چراغ رومیزی هوشمند',
        'تصفیه‌کننده هوا HEPA',
        'ست ظروف سرامیکی',
        'ماگ حرارتی استیل',
      ],
      'fashion': [
        'کفش رانینگ تنفسی',
        'کوله‌پشتی ضدسرقت شهری',
        'سویشرت کتان ارگانیک',
        'عینک آفتابی پلاریزه',
        'ساعت مچی کلاسیک استیل',
        'کیف چرم دست‌دوز',
      ],
      'beauty': [
        'سرم ویتامین C روشن‌کننده',
        'سشوار یونیک حرفه‌ای',
        'مسواک برقی سونیک',
        'کرم آبرسان هیالورونیک',
        'عطر ادوپرفیوم ۱۰۰ میل',
        'ریش‌تراش ضدآب سه‌تیغه',
      ],
      'sports': [
        'تشک یوگا ضدلغزش',
        'قمقمه عایق دوجداره',
        'دمبل قابل تنظیم ۲۰ کیلویی',
        'چادر مسافرتی چهارنفره',
        'کفش کوهنوردی گورتکس',
        'طناب ورزشی بلبرینگی',
      ],
      'books': [
        'دفتر برنامه‌ریزی روزانه',
        'روان‌نویس مهندسی ۰.۵',
        'ست ماژیک طراحی ۳۶ رنگ',
        'چراغ مطالعه شارژی',
        'استند چوبی کتاب و تبلت',
        'کیف ابزار طراحی',
      ],
      'tools': [
        'دریل شارژی براشلس',
        'تراز لیزری ۱۶ خط',
        'جعبه ابزار ۱۱۲ پارچه',
        'آچار فرانسه دقیق',
        'مولتی‌متر دیجیتال هوشمند',
        'چراغ قوه پلیسی زوم‌دار',
      ],
      'gaming': [
        'دسته بازی وایرلس دوال‌سنس',
        'هدست گیمینگ ۷.۱ کاناله',
        'موس‌پد RGB سایز XL',
        'صندلی گیمینگ ارگونومیک',
        'کارت کپچر 4K استریم',
        'خنک‌کننده مغناطیسی موبایل',
      ],
    };

    const editions = [
      'پرو مکس',
      'اولترا',
      'نسخه ۲۰۲۶',
      'پلاس',
      'استودیو',
      'پریمیوم',
      'استاندارد',
      'کامپکت',
    ];

    const materials = ['آلومینیوم آنودایز', 'پلیمر فشرده', 'استیل ضدزنگ', 'فیبر کربن'];
    const warranties = ['۱۸ ماه گارانتی شرکتی', '۲۴ ماه گارانتی تعویض', '۱۲ ماه ضمانت اصالت'];

    final categories = categoryTemplates
        .map(
          (c) => CategoriesCompanion.insert(
            id: c.$1,
            title: c.$2,
            iconName: c.$3,
            colorHex: c.$4,
          ),
        )
        .toList();

    final baseDate = DateTime(2026, 11, 25, 12);
    final products = <ProductsCompanion>[];

    for (var i = 1; i <= totalSeedProducts; i++) {
      final cat = categoryTemplates[(i - 1) % categoryTemplates.length];
      final bases = productBases[cat.$1]!;
      final baseName = bases[(i ~/ categoryTemplates.length) % bases.length];
      final brand = brands[(i * 7) % brands.length];
      final edition = editions[(i * 3) % editions.length];
      final modelCode = 'M${100 + (i % 900)}';
      final name = '$baseName $brand مدل $edition ($modelCode)';

      // Deterministic price spread from 180,000 to 48,000,000 Toman.
      final price = 180000 + ((i * 7919) % 480) * 100000;

      // Include out-of-stock (0), low stock (1..5), and healthy stock (6..60).
      final modStock = i % 19;
      final stock = modStock == 0
          ? 0
          : (modStock <= 3 ? modStock + 1 : 6 + (i * 5) % 55);

      // Guaranteed 100 to 300 images per product as required by the spec.
      final imageCount = 100 + ((i * 37) % 201);

      final createdAt = baseDate.subtract(Duration(hours: i * 2));
      final specs = [
        {'label': 'برند', 'value': brand},
        {'label': 'کد مدل', 'value': modelCode},
        {'label': 'جنس بدنه', 'value': materials[i % materials.length]},
        {'label': 'ضمانت', 'value': warranties[i % warranties.length]},
        {'label': 'تعداد تصاویر گالری', 'value': '$imageCount تصویر HD'},
        {'label': 'ارسال', 'value': 'ارسال سریع همان‌روز'},
      ];

      final description =
          '$name یکی از محصولات منتخب دسته‌بندی ${cat.$2} است که با طراحی مهندسی‌شده، '
          'کیفیت ساخت بالا (${materials[i % materials.length]}) و ${warranties[i % warranties.length]} '
          'عرضه می‌شود. در گالری این کالا $imageCount تصویر از زوایای مختلف، جزئیات بافت، '
          'بسته‌بندی و رنگ‌بندی در دسترس شماست.';

      products.add(
        ProductsCompanion.insert(
          id: Value(i),
          name: name,
          normalizedName: normalizePersianSearch(name),
          description: description,
          price: price,
          categoryId: cat.$1,
          categoryName: cat.$2,
          stock: stock,
          imageCount: imageCount,
          specsJson: jsonEncode(specs),
          createdAt: createdAt,
          isFavorite: Value(i <= 4),
        ),
      );
    }

    final notifications = [
      NotificationsCompanion.insert(
        id: 'notif-product-1',
        title: 'تخفیف ویژه هدفون بی‌سیم نویزکنسلینگ',
        body: 'کالای پیشنهادی امروز با گالری کامل و ارسال فوری آماده سفارش است.',
        type: 'product',
        receivedAt: baseDate.subtract(const Duration(minutes: 25)),
        isRead: const Value(false),
        productId: const Value(1),
      ),
      NotificationsCompanion.insert(
        id: 'notif-general-1',
        title: 'جشنواره پاییزی کالاهای دیجیتال و خانه',
        body: 'تا ۴۰٪ پیشنهاد ویژه روی محصولات منتخب — برای مشاهده صفحه جشنواره کلیک کنید.',
        type: 'general',
        receivedAt: baseDate.subtract(const Duration(hours: 3)),
        isRead: const Value(false),
        topicId: const Value('autumn-festival'),
      ),
      NotificationsCompanion.insert(
        id: 'notif-account-1',
        title: 'وضعیت حساب کاربری شما',
        body: 'امتیاز باشگاه مشتریان شما به‌روزرسانی شد. جزئیات حساب کاربری را ببینید.',
        type: 'account',
        receivedAt: baseDate.subtract(const Duration(days: 1)),
        isRead: const Value(true),
      ),
    ];

    return SeedBatchPayload(
      categories: categories,
      products: products,
      notifications: notifications,
    );
  }
}
