# گزارش تست‌های انجام‌شده (Test Report)

## ۱. تحلیل استاتیک کد (`flutter analyze`)
* **دستور اجراشده:** `fvm flutter analyze`
* **قوانین فعال:** `package:very_good_analysis/analysis_options.yaml` (`very_good_analysis: ^11.0.0`)
* **نتیجه:** `No issues found!` — **۰ خطا، ۰ هشدار**

---

## ۲. مجموعه تست‌های خودکار (`flutter test`)
* **دستور اجراشده:** `fvm flutter test --reporter expanded`
* **نتیجه کلی:** **۲۱ از ۲۱ تست با موفقیت پاس شد (`All tests passed!` در حدود ۲ ثانیه)**

### الف) تست‌های Core، نرمال‌سازی فارسی، Deep Link و Notification Routing
فایل: `test/core/persian_normalizer_and_deeplink_test.dart`
1. نرمال‌سازی حروف عربی/فارسی (`ي/ى/ئ` به `ی`، `ك` به `ک`) و حذف فاصله‌های اضافه
2. فرمت‌بندی قیمت به تومان با جداکننده هزارگان
3. پارس لینک اختصاصی محصول (`iranshop://product/42`)
4. پارس لینک App Link محصول (`https://iranshop.hub/product/105`)
5. پارس لینک‌های `cart`، `favorites`، `account`، `notifications` و `promo`
6. هدایت دقیق هر ۳ نوع اعلان (`product`، `general`، `account`) به مسیر مقصد

### ب) تست‌های دیتابیس SQLite (Drift) با ۱۰,۵۰۰ محصول و Repositoryها
فایل: `test/features/database/catalog_and_repositories_test.dart` (اجرا روی `NativeDatabase.memory()`)
1. تولید و درج ۱۰,۵۰۰ محصول در Background Isolate و عدم Seed مجدد غیرضروری
2. صفحه‌بندی ۲۰تایی بدون هم‌پوشانی یا جاافتادگی در مرز صفحات
3. جستجو + فیلتر دسته‌بندی + محدوده قیمت + مرتب‌سازی هم‌زمان
4. ارائه هم‌زمان ۱۰۰ تا ۳۰۰ تصویر در `ProductDetail.images` برای محصولات مختلف
5. افزودن/حذف علاقه‌مندی‌ها و Persist در SQLite
6. اعمال قوانین موجودی سبد خرید (جلوگیری از خرید کالای ناموجود و سقف موجودی انبار)
7. حفظ نشست کاربری در `LocalAuthRepository` پس از شبیه‌سازی اجرای مجدد

### پ) تست‌های لایه BLoC و Analytics
فایل: `test/features/bloc/blocs_test.dart`
1. `ProductListBloc`: بارگذاری صفحه اول ۲۰تایی و دسته‌بندی‌ها
2. `ProductDetailBloc`: بارگذاری گالری ۱۴۰ تصویری و ثبت رویداد `view_product`
3. `CartBloc`: نمایش پیام هشدار هنگام عبور از سقف موجودی
4. `AuthBloc`: ورود موفق و ثبت رویداد `login`

### ت) تست‌های ویجت (Widget Tests)
فایل: `test/widget/app_widgets_test.dart`
1. `ProductCard`: نمایش نام، دسته‌بندی، نشانگر موجودی محدود، تعداد تصاویر و عملکرد دکمه علاقه‌مندی
2. `CartPage`: نمایش اقلام، تعداد کل اقلام (`2 عدد`) و مبلغ نهایی محاسبه‌شده (`9,000,000 تومان`)

### ث) راه‌اندازی وابستگی‌ها
تست `test/core/service_locator_test.dart` همان تابع راه‌اندازی برنامه را با Firebase غیرفعال و SQLite در حافظه اجرا می‌کند. تست هویت دیتابیس تزریق‌شده، خواندن تعداد محصولات از Repository، اشتراک نمونه Repository و مستقل بودن دو نمونه ProductListBloc را بررسی می‌کند.

### تست زنده Firebase روی Android 14

در پروژهٔ آزمایشی `iran-shop-hub-test`، پیام واقعی FCM HTTP v1 به توکن نصب شبیه‌ساز Google Play ارسال شد. در پیش‌زمینه عنوان اعلان در سرویس اعلان Android مشاهده شد. در پس‌زمینه، لمس اعلان محصول ۱۰۵ را باز کرد. روی APK نهایی Release نیز پس از بستن پردازش با `am stop-app`، لمس پیام تازه مستقیماً صفحهٔ همان محصول با ۱۶۶ تصویر را باز کرد.

در بیلد آزمایشی، فراخوانی Crashlytics.crash در بافر crash اندروید با FirebaseCrashlyticsTestCrash ثبت شد و اپ مجدداً اجرا شد. در شبکهٔ آزمایش، DNS برای app-measurement.com و firebase-settings.crashlytics.com آدرس مسدودشده برگرداند. دریافت رویداد Analytics و گزارش کرش در کنسول تأیید نشد.

### زبان رابط
تست `test/core/app_language_test.dart` زبان پیش‌فرض فارسی، انتخاب انگلیسی و بازیابی ترجیح از SharedPreferences را بررسی می‌کند. روی Android 14 نیز پس از تغییر زبان در «حساب من» و توقف و اجرای مجدد پردازش، صفحهٔ اصلی انگلیسی نمایش داده شد. محتوای ذخیره‌شدهٔ محصولات و پیام‌های دریافتی به زبان دادهٔ اصلی نمایش داده می‌شوند.
