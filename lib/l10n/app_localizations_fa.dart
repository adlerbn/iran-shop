// ignore_for_file: deprecated_member_use

// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Persian (`fa`).
class AppLocalizationsFa extends AppLocalizations {
  AppLocalizationsFa([String locale = 'fa']) : super(locale);

  @override
  String get stockLimit => 'حداکثر';

  @override
  String get increaseQuantity => 'افزایش تعداد';

  @override
  String get decreaseQuantity => 'کاهش تعداد';

  @override
  String get removeItem => 'حذف کالا';

  @override
  String get viewCart => 'برو به سبد خرید';

  @override
  String get iranShopHub => 'ایران‌شاپ هاب';

  @override
  String get outOfStock => 'ناموجود';

  @override
  String onlyLeft(int stock) {
    final intl.NumberFormat stockNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String stockString = stockNumberFormat.format(stock);

    return 'تنها $stockString عدد';
  }

  @override
  String lowStockLeft(int stock) {
    final intl.NumberFormat stockNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String stockString = stockNumberFormat.format(stock);

    return 'موجودی محدود ($stockString عدد)';
  }

  @override
  String get inStock => 'موجود';

  @override
  String inStockAvailable(int stock) {
    final intl.NumberFormat stockNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String stockString = stockNumberFormat.format(stock);

    return 'موجود در انبار ($stockString عدد)';
  }

  @override
  String get somethingWentWrong => 'مشکلی پیش آمد';

  @override
  String get tryAgain => 'تلاش مجدد';

  @override
  String get shop => 'فروشگاه';

  @override
  String get favorites => 'علاقه‌مندی‌ها';

  @override
  String get cart => 'سبد خرید';

  @override
  String get account => 'حساب کاربری';

  @override
  String get myAccount => 'حساب من';

  @override
  String priceInTomans(Object amount) {
    return '$amount تومان';
  }

  @override
  String get premiumUserAliRezaei => 'کاربر ویژه (علی رضایی)';

  @override
  String get standardUserSaraMohammadi => 'کاربر استاندارد (سارا محمدی)';

  @override
  String get enterAValidEmailAddressAndA =>
      'لطفاً ایمیل معتبر و رمز عبور حداقل ۶ کاراکتری وارد کنید.';

  @override
  String get goldMember => 'عضو طلایی';

  @override
  String get silverMember => 'عضو نقره‌ای';

  @override
  String get newMember => 'عضو جدید';

  @override
  String get signInToYourAccount => 'وارد حساب کاربری شوید';

  @override
  String get signInToManageYourProfileAnd =>
      'برای مدیریت پروفایل و مشاهده اطلاعات حساب خود وارد شوید. وضعیت ورود پس از بستن برنامه حفظ می‌شود.';

  @override
  String get accountSignIn => 'ورود به حساب کاربری';

  @override
  String get email => 'ایمیل';

  @override
  String get phoneNumber => 'شماره تماس';

  @override
  String get memberSince => 'عضویت از تاریخ';

  @override
  String get signOut => 'خروج از حساب کاربری';

  @override
  String get favoriteProducts => 'لیست علاقه‌مندی‌ها';

  @override
  String products(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString کالا';
  }

  @override
  String get myCart => 'سبد خرید من';

  @override
  String items(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString عدد';
  }

  @override
  String get receivedNotifications => 'اعلان‌های دریافتی';

  @override
  String unread(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString خوانده‌نشده';
  }

  @override
  String get view => 'مشاهده';

  @override
  String get firebaseEventsErrorsAndDeepLinks =>
      'گزارش رویدادهای Firebase، خطاها و تست دیپ‌لینک';

  @override
  String get signInWithADemoAccount => 'ورود با حساب آزمایشی';

  @override
  String get chooseADemoAccountBelowOrEnter =>
      'یکی از دو حساب آزمایشی را انتخاب کنید یا ایمیل و رمز همان حساب را وارد کنید.';

  @override
  String get invalidCredentials => 'ایمیل یا رمز عبور اشتباه است.';

  @override
  String get enterAValidEmailAddress => 'ایمیل معتبر وارد کنید';

  @override
  String get password => 'رمز عبور';

  @override
  String get useAtLeastCharacters => 'رمز عبور حداقل ۶ کاراکتر باشد';

  @override
  String get signIn => 'ورود';

  @override
  String addedToCartItems(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'به سبد خرید اضافه شد ($countString عدد)';
  }

  @override
  String get cartQuantityUpdated => 'تعداد در سبد خرید به‌روزرسانی شد';

  @override
  String get thisProductIsOutOfStock => 'این محصول در حال حاضر ناموجود است.';

  @override
  String youHaveSelectedAllAvailableUnits(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'حداکثر موجودی قابل سفارش ($countString عدد) انتخاب شده است.';
  }

  @override
  String get productNotFound => 'محصول یافت نشد.';

  @override
  String orderQuantityCannotExceedTheUnitsAvailable(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'تعداد سفارش نمی‌تواند بیشتر از موجودی ($countString عدد) باشد.';
  }

  @override
  String get clearCart => 'خالی کردن';

  @override
  String get yourCartIsEmpty => 'سبد خرید شما خالی است';

  @override
  String get addProductsToYourCartYourItems =>
      'محصولات موردنظر خود را به سبد خرید اضافه کنید. اطلاعات سبد پس از بستن برنامه حفظ می‌شود.';

  @override
  String get browseTheShop => 'مرور فروشگاه';

  @override
  String unitPriceAndStock(int stock, Object price) {
    final intl.NumberFormat stockNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String stockString = stockNumberFormat.format(stock);

    return 'موجودی انبار: $stockString عدد • قیمت واحد: $price';
  }

  @override
  String get totalQuantity => 'تعداد کل اقلام';

  @override
  String itemsSummary(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString عدد';
  }

  @override
  String get orderTotal => 'مبلغ نهایی قابل پرداخت';

  @override
  String demoOrderPlacedForItemsTotaling(int count, Object amount) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'سفارش آزمایشی ($countString کالا به مبلغ $amount) ثبت شد.';
  }

  @override
  String get placeDemoOrder => 'ثبت سفارش آزمایشی';

  @override
  String get yourFavoritesListIsEmpty => 'لیست علاقه‌مندی‌ها خالی است';

  @override
  String get tapTheHeartOnAProductTo =>
      'محصولات موردعلاقه خود را با لمس آیکون قلب ذخیره کنید تا همیشه در دسترس باشند.';

  @override
  String get browseProducts => 'مشاهده محصولات';

  @override
  String get shopNotifications => 'اعلان‌های فروشگاه';

  @override
  String get productUpdatesOffersAndAccountNotifications =>
      'اعلان‌های محصولات، پیشنهادات و حساب کاربری';

  @override
  String get newNotification => 'اعلان جدید';

  @override
  String specialOfferOnProduct(int id) {
    final intl.NumberFormat idNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String idString = idNumberFormat.format(id);

    return 'پیشنهاد ویژه محصول #$idString';
  }

  @override
  String get backInStockTapToSeeProduct =>
      'موجودی جدید ثبت شد! برای مشاهده جزئیات و ۳۰۰ تصویر کالا کلیک کنید.';

  @override
  String get seasonalFestivalUpdate => 'اطلاعیه ویژه جشنواره فصلی';

  @override
  String get todaySDiscountsAreLiveSeeThe =>
      'تخفیف‌های شگفت‌انگیز امروز فعال شدند. جزئیات کمپین را ببینید.';

  @override
  String get securityAndAccountUpdate => 'به‌روزرسانی امنیتی و حساب کاربری';

  @override
  String get yourMembershipStatusAndPointsHaveBeen =>
      'وضعیت اشتراک و امتیاز حساب کاربری شما بررسی و به‌روزرسانی شد.';

  @override
  String get eventsErrorsAndDeepLinks => 'گزارش رویدادها، خطاها و دیپ‌لینک';

  @override
  String get testADeepLink => 'تست ورود از طریق لینک (Deep Link)';

  @override
  String get product => 'محصول #۴۲';

  @override
  String get festival => 'جشنواره';

  @override
  String get openLink => 'اجرای لینک ورودی';

  @override
  String get crashReportsCrashlytics => 'گزارش خطاها (Crashlytics)';

  @override
  String get simulateAnError => 'شبیه‌سازی خطا';

  @override
  String get noErrorsRecordedYet => 'هنوز خطایی ثبت نشده است.';

  @override
  String get recordedEventsFirebaseAnalytics =>
      'رویدادهای ثبت‌شده (Firebase Analytics)';

  @override
  String get noEventsRecordedYet => 'هنوز رویدادی ثبت نشده است.';

  @override
  String get notificationCenter => 'مرکز اعلان‌ها';

  @override
  String get markAllAsRead => 'خواندن همه';

  @override
  String get simulateANotification =>
      'شبیه‌سازی دریافت اعلان آزمایشی (Local + FCM Handler):';

  @override
  String get productNotification => 'اعلان محصول';

  @override
  String get generalNotification => 'اعلان عمومی';

  @override
  String get accountNotification => 'اعلان حساب کاربری';

  @override
  String get noNotifications => 'اعلانی وجود ندارد';

  @override
  String get useTheButtonsAboveToSimulateA =>
      'از دکمه‌های بالا برای شبیه‌سازی اعلان محصول، عمومی یا حساب کاربری استفاده کنید.';

  @override
  String get todaySFlashSale => 'فروش شگفت‌انگیز امروز';

  @override
  String get limitedStockProductsWithSameDayShipping =>
      'محصولات منتخب با موجودی محدود و ارسال همان‌روز در این کمپین قرار دارند.';

  @override
  String get iranShopAutumnFestival => 'جشنواره پاییزی ایران‌شاپ';

  @override
  String get exploreElectronicsHomeGoodsSportsAndTools =>
      'بهترین کالاهای دیجیتال، خانه و آشپزخانه، ورزش و ابزار با بررسی تخصصی و گالری کامل.';

  @override
  String campaignCode(Object id) {
    return 'کد کمپین: $id';
  }

  @override
  String get browseStoreProducts => 'مشاهده محصولات فروشگاه';

  @override
  String couldNotLoadProductDetails(Object error) {
    return 'خطا در دریافت اطلاعات محصول: $error';
  }

  @override
  String couldNotLoadProducts(Object error) {
    return 'خطا در بارگذاری لیست محصولات: $error';
  }

  @override
  String couldNotSearchOrFilterProducts(Object error) {
    return 'خطا در جستجو و فیلتر محصولات: $error';
  }

  @override
  String get productDetails => 'جزئیات محصول';

  @override
  String get productNotFoundSummary => 'محصول یافت نشد';

  @override
  String get thisProductMayHaveBeenRemovedOr =>
      'این محصول ممکن است حذف شده یا شناسه نامعتبر باشد.';

  @override
  String get couldNotLoadThisProduct => 'خطا در بارگذاری محصول';

  @override
  String get removeFromFavorites => 'حذف از علاقه‌مندی‌ها';

  @override
  String get addToFavorites => 'افزودن به علاقه‌مندی‌ها';

  @override
  String images(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString تصویر';
  }

  @override
  String addedOn(Object date) {
    return 'تاریخ ثبت: $date';
  }

  @override
  String get productDescription => 'توضیحات کامل محصول';

  @override
  String get specifications => 'مشخصات فنی محصول';

  @override
  String get retailPrice => 'قیمت مصرف‌کننده';

  @override
  String get addToCart => 'افزودن به سبد خرید';

  @override
  String galleryImages(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'گالری تصاویر ($countString تصویر)';
  }

  @override
  String get iranShop => 'فروشگاه ایران‌شاپ';

  @override
  String productsPerPage(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString محصول • صفحه‌بندی ۲۰تایی';
  }

  @override
  String get notifications => 'اعلان‌ها';

  @override
  String get firebaseEventsAndDeepLinks =>
      'گزارش رویدادهای Firebase و دیپ‌لینک';

  @override
  String get searchProductsByName => 'جستجوی محصول (مثلاً هدفون، اسپرسوساز)...';

  @override
  String get filter => 'فیلتر';

  @override
  String priceTo(Object low, Object high) {
    return 'قیمت: $low تا $high';
  }

  @override
  String get newestFirst => 'جدیدترین';

  @override
  String get oldestFirst => 'قدیمی‌ترین';

  @override
  String get lowestPrice => 'ارزان‌ترین';

  @override
  String get highestPrice => 'گران‌ترین';

  @override
  String get removeFilters => 'حذف فیلترها';

  @override
  String matchingProductCount(int shown, int total) {
    final intl.NumberFormat shownNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String shownString = shownNumberFormat.format(shown);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'نمایش $shownString از $totalString محصول یافت‌شده';
  }

  @override
  String get unknownError => 'خطای ناشناخته';

  @override
  String get noProductsMatch => 'محصولی با این مشخصات پیدا نشد';

  @override
  String get tryAnotherSearchCategoryOrPriceRange =>
      'عبارت جستجو یا فیلترهای قیمت و دسته‌بندی را تغییر دهید.';

  @override
  String get clearFilters => 'پاک کردن فیلترها';

  @override
  String endOfListProducts(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'پایان فهرست محصولات ($countString مورد)';
  }

  @override
  String get filterAndSort => 'فیلتر و مرتب‌سازی پیشرفته';

  @override
  String get clearAll => 'پاک کردن همه';

  @override
  String get sortBy => 'مرتب‌سازی بر اساس';

  @override
  String get categoriesSelectMultiple => 'دسته‌بندی‌ها (انتخاب چندگانه)';

  @override
  String get priceRange => 'محدوده قیمت';

  @override
  String from(Object price) {
    return 'از $price';
  }

  @override
  String to(Object price) {
    return 'تا $price';
  }

  @override
  String get applyFilters => 'اعمال فیلترها';

  @override
  String get zoom => 'بزرگنمایی';

  @override
  String all(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'همه ($countString)';
  }

  @override
  String imagePosition(int index, int count) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'تصویر $indexString از $countString';
  }
}
