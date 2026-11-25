# تصمیم‌های کلیدی معماری و شناسایی گلوگاه‌های عملکردی (ADRs)

## ADR-1: انتخاب `flutter_bloc` + `bloc_concurrency`
* **تصمیم:** استفاده از `flutter_bloc 9.1.1` به همراه `bloc_concurrency 0.3.0`.
* **دلیل:**
  * در `ProductListBloc`، رویداد `ProductListNextPageRequested` با ترنسفورمر `droppable()` محافظت شده تا اسکرول سریع کاربر درخواست‌های تکراری صفحه‌بندی ایجاد نکند.
  * رویدادهای `ProductListSearchChanged` و `ProductListFilterApplied` با `restartable()` پیاده‌سازی شده‌اند تا با تغییر سریع عبارت جستجو یا فیلتر، کوئری‌های قدیمی بلافاصله لغو شوند.
  * در لایه UI از `BlocSelector` در کارت‌های محصول و سبد خرید استفاده شده تا تغییر تعداد یک محصول، کل لیست ۲۰ یا ۱۰۰تایی را Rebuild نکند.

## ADR-2: ذخیره‌سازی و کوئری ۱۰,۰۰۰+ محصول با Drift (SQLite) + Background Isolate
* **گلوگاه شناسایی‌شده:** نگهداری ۱۰,۵۰۰ محصول در RAM و فیلتر/مرتب‌سازی روی Main Isolate باعث فریز شدن Startup و Drop Frame هنگام تایپ جستجو می‌شود.
* **راه‌حل:**
  * تعریف جدول `Products` با ۵ ایندکس ترکیبی (`normalizedName`, `categoryId`, `price`, `createdAt`, `isFavorite`).
  * تولید ۱۰,۵۰۰ رکورد در `Isolate.run(...)` (`CatalogSeeder`) و درج دسته‌ای (Chunk های ۵۰۰تایی) در یک Transaction واحد برای راه‌اندازی بسیار سریع در اولین اجرا.
  * کوئری‌های صفحه‌بندی ۲۰تایی همراه با Tie-breaker (`OrderingTerm.asc(id)`) برای جلوگیری از تکراری شدن یا جا افتادن آیتم‌ها در مرز صفحات هنگام اسکرول بی‌نهایت.

## ADR-3: مدیریت حافظه برای گالری‌های ۱۰۰ تا ۳۰۰ تصویری (پیشگیری از OOM)
* **گلوگاه شناسایی‌شده:** در صفحه جزئیات، هر محصول هم‌زمان ۱۰۰ تا ۳۰۰ تصویر دارد. اگر تصاویر بدون `.builder` یا با رزولوشن خام در `ImageCache` لود شوند، اپلیکیشن در استفاده طولانی‌مدت دچار خطای Out Of Memory (OOM) می‌شود.
* **راه‌حل:**
  1. **رندر تنبل (Lazy Rendering):** استفاده از `PageView.builder` برای کاروسل اصلی، `ListView.builder` با `itemExtent` ثابت برای نوار Thumbnailها، و `GridView.builder` برای نمایش تمام تصاویر.
  2. **سقف حافظه ImageCache:** محدود کردن `PaintingBinding.instance.imageCache` به ۲۲۰ تصویر و حداکثر `80 MB` در `main.dart`.
  3. **رندر در سایز هدف (`ProductArtworkProvider`):** تولید تصاویر با ابعاد دقیق موردنیاز هر ویجت (`128px` برای Thumbnail، `280px` برای کارت لیست، `640px` برای کاروسل و `1100px` برای زوم تمام‌صفحه) و جداسازی لایه رندر با `RepaintBoundary`. این روش علاوه بر پیشگیری از مصرف اضافه RAM، عملکرد ۱۰۰٪ آفلاین و بدون تصویر شکسته را تضمین می‌کند (در حالی که مسیر `CachedNetworkImage` نیز برای URLهای شبکه با `memCacheWidth`/`memCacheHeight` فعال است).

## ADR-4: پیاده‌سازی واقعی Firebase با Safe Bootstrap Fallback
* **چالش:** طبق مستند تسک، ساخت پروژه در Firebase Console و قرار دادن کلید واقعی الزامی نیست اما پیاده‌سازی سرویس‌های Firebase الزامی است.
* **راه‌حل:** `Firebase.initializeApp()` در `main.dart` با محافظ امن اجرا می‌شود. سرویس‌های `FirebaseAnalyticsService`، `FirebaseCrashReportingService` و `PushNotificationService` کد واقعی FlutterFire را صدا می‌زنند و هم‌زمان تمام رویدادها و خطاها را در یک Buffer محلی قابل مشاهده در صفحه **Diagnostics** ثبت می‌کنند تا در محیط بدون کلید Console هم اپ بدون کرش کار کند و قابل راستی‌آزمایی باشد.

## تزریق وابستگی در زمان راه‌اندازی
تابع `configureDependencies` وضعیت واقعی راه‌اندازی Firebase و نمونه دیتابیس را به GetIt می‌دهد. تست‌ها می‌توانند دیتابیس درون‌حافظه‌ای را از همین مسیر وارد کنند. سپس کد تولیدشده با `injectable` سرویس‌ها را به‌صورت Singleton، مخزن‌ها را به‌صورت Lazy Singleton و BLoCها و Cubit را به‌صورت Factory ثبت می‌کند. در نتیجه دو صفحه می‌توانند از یک مخزن بخوانند و هر کدام چرخهٔ عمر BLoC خود را مدیریت کنند.
