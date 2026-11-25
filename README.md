# ایران‌شاپ هاب (Iran Shop Hub)

یک اپلیکیشن فروشگاهی موبایل (Android & iOS) با معماری **Feature-First Clean Architecture**، مدیریت وضعیت **`flutter_bloc`**، دیتابیس محلی ایندکس‌شده **`Drift (SQLite)`** و طراحی **Material 3**، توسعه‌یافته روی آخرین نسخه پایدار **Flutter 3.50.1 / Dart 3.14.0**.

---

## پیش‌نیازها و راه‌اندازی

* **Flutter SDK:** `3.50.1` (`channel stable`)
* **Dart SDK:** `3.14.0`
* **Java:** JDK 17+ (برای بیلد اندروید با AGP 9 / Gradle 9.5)
* **مدیریت نسخه SDK:** پروژه شامل فایل `.fvmrc` برای **FVM** است.

### اجرای پروژه
```bash
# ۱. انتخاب نسخه SDK پروژه
fvm use 3.50.1

# ۲. دریافت پکیج‌ها
fvm flutter pub get

# ۳. (در صورت تغییر جداول Drift یا وابستگی‌های injectable) تولید کد
fvm dart run build_runner build

# ۴. اجرای اپلیکیشن
fvm flutter run
```

### اجرای تست‌ها و تحلیل استاتیک
```bash
fvm flutter analyze
fvm flutter test
```

### ساخت خروجی Release APK
```bash
fvm flutter build apk --release
# فایل خروجی: build/app/outputs/flutter-apk/app-release.apk
```

---

## داده‌های آزمایشی (Offline-First)
* **کاتالوگ محصولات:** ۱۰,۵۰۰ محصول در ۸ دسته‌بندی مختلف به‌صورت خودکار در اولین اجرا در یک **Background Isolate** درون SQLite Seed می‌شوند.
* **گالری تصاویر:** هر محصول بین **۱۰۰ تا ۳۰۰ تصویر** مجزا دارد که همگی هم‌زمان در مدل جزئیات محصول ارائه می‌شوند و با رندر دقیق در سایز هدف (`ProductArtworkProvider`) بدون نیاز به اینترنت نمایش داده می‌شوند.
* **حساب‌های کاربری آزمایشی:**
  * کاربر ویژه: `ali@iranshop.ir` / رمز: `password123`
  * کاربر استاندارد: `sara@iranshop.ir` / رمز: `password123`
  * یا ورود با هر ایمیل معتبر و رمز حداقل ۶ کاراکتری.

---

## تست ورود از طریق لینک (Deep Linking)
اپلیکیشن از لینک‌های `iranshop://...` و `https://iranshop.hub/...` (هم در Cold Start و هم در Warm State) پشتیبانی می‌کند:

```bash
# باز کردن صفحه جزئیات محصول شماره ۴۲
adb shell am start -a android.intent.action.VIEW -d "iranshop://product/42" com.iranshop.hub.iran_shop_hub

# باز کردن سبد خرید
adb shell am start -a android.intent.action.VIEW -d "iranshop://cart" com.iranshop.hub.iran_shop_hub

# باز کردن علاقه‌مندی‌ها
adb shell am start -a android.intent.action.VIEW -d "iranshop://favorites" com.iranshop.hub.iran_shop_hub

# باز کردن حساب کاربری
adb shell am start -a android.intent.action.VIEW -d "iranshop://account" com.iranshop.hub.iran_shop_hub

# باز کردن صفحه جشنواره (اعلان عمومی)
adb shell am start -a android.intent.action.VIEW -d "https://iranshop.hub/promo/autumn-festival" com.iranshop.hub.iran_shop_hub
```

همچنین از طریق آیکون **آنالیتیکس / Diagnostics** در صفحه اصلی یا منوی حساب کاربری می‌توانید تست Deep Link، شبیه‌سازی اعلان‌ها و مشاهده زنده رویدادهای Firebase را انجام دهید.

---

## مستندات تکمیلی
* [مستندات قابلیت‌های پیاده‌سازی‌شده](docs/FEATURES.md)
* [تصمیم‌های معماری و بهینه‌سازی گلوگاه‌های عملکردی (ADRs)](docs/ARCHITECTURE_AND_PERFORMANCE.md)
* [گزارش تست‌های انجام‌شده](docs/TEST_REPORT.md)

زبان پیش‌فرض رابط فارسی است. از آیکون کرهٔ زمین در «حساب من» می‌توانید انگلیسی یا فارسی را انتخاب کنید. انتخاب پس از اجرای مجدد حفظ می‌شود. رشته‌های رابط در `lib/l10n` قرار دارند و با `fvm flutter gen-l10n` تولید می‌شوند.
