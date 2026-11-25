// ignore_for_file: deprecated_member_use

// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get iranShopHub => 'Iran Shop Hub';

  @override
  String get outOfStock => 'Out of stock';

  @override
  String onlyLeft(Object stock) {
    return 'Only $stock left';
  }

  @override
  String lowStockLeft(Object stock) {
    return 'Low stock ($stock left)';
  }

  @override
  String get inStock => 'In stock';

  @override
  String inStockAvailable(Object stock) {
    return 'In stock ($stock available)';
  }

  @override
  String get somethingWentWrong => 'Something went wrong';

  @override
  String get tryAgain => 'Try again';

  @override
  String get shop => 'Shop';

  @override
  String get favorites => 'Favorites';

  @override
  String get cart => 'Cart';

  @override
  String get account => 'Account';

  @override
  String get myAccount => 'My account';

  @override
  String priceInTomans(Object amount) {
    return '$amount tomans';
  }

  @override
  String get premiumUserAliRezaei => 'Premium user (Ali Rezaei)';

  @override
  String get standardUserSaraMohammadi => 'Standard user (Sara Mohammadi)';

  @override
  String get enterAValidEmailAddressAndA =>
      'Enter a valid email address and a password of at least 6 characters.';

  @override
  String get goldMember => 'Gold member';

  @override
  String get silverMember => 'Silver member';

  @override
  String get newMember => 'New member';

  @override
  String get signInToYourAccount => 'Sign in to your account';

  @override
  String get signInToManageYourProfileAnd =>
      'Sign in to manage your profile and see your account details. You will stay signed in when you reopen the app.';

  @override
  String get accountSignIn => 'Account sign-in';

  @override
  String get email => 'Email';

  @override
  String get phoneNumber => 'Phone number';

  @override
  String get memberSince => 'Member since';

  @override
  String get signOut => 'Sign out';

  @override
  String get favoriteProducts => 'Favorite products';

  @override
  String products(Object count) {
    return '$count products';
  }

  @override
  String get myCart => 'My cart';

  @override
  String items(Object count) {
    return '$count items';
  }

  @override
  String get receivedNotifications => 'Received notifications';

  @override
  String unread(Object count) {
    return '$count unread';
  }

  @override
  String get view => 'View';

  @override
  String get firebaseEventsErrorsAndDeepLinks =>
      'Firebase events, errors and deep links';

  @override
  String get signInWithADemoAccount => 'Sign in with a demo account';

  @override
  String get chooseADemoAccountBelowOrEnter =>
      'Choose a demo account below or enter your own email address.';

  @override
  String get enterAValidEmailAddress => 'Enter a valid email address';

  @override
  String get password => 'Password';

  @override
  String get useAtLeastCharacters => 'Use at least 6 characters';

  @override
  String get signIn => 'Sign in';

  @override
  String addedToCartItems(Object count) {
    return 'Added to cart ($count items)';
  }

  @override
  String get cartQuantityUpdated => 'Cart quantity updated';

  @override
  String get thisProductIsOutOfStock => 'This product is out of stock.';

  @override
  String youHaveSelectedAllAvailableUnits(Object count) {
    return 'You have selected all $count available units.';
  }

  @override
  String get productNotFound => 'Product not found.';

  @override
  String orderQuantityCannotExceedTheUnitsAvailable(Object count) {
    return 'Order quantity cannot exceed the $count units available.';
  }

  @override
  String get clearCart => 'Clear cart';

  @override
  String get yourCartIsEmpty => 'Your cart is empty';

  @override
  String get addProductsToYourCartYourItems =>
      'Add products to your cart. Your items will be saved when you close the app.';

  @override
  String get browseTheShop => 'Browse the shop';

  @override
  String unitPriceAndStock(Object stock, Object price) {
    return 'Stock: $stock • Unit price: $price';
  }

  @override
  String get totalQuantity => 'Total quantity';

  @override
  String itemsSummary(Object count) {
    return '$count items';
  }

  @override
  String get orderTotal => 'Order total';

  @override
  String demoOrderPlacedForItemsTotaling(Object count, Object amount) {
    return 'Demo order placed for $count items totaling $amount.';
  }

  @override
  String get placeDemoOrder => 'Place demo order';

  @override
  String get yourFavoritesListIsEmpty => 'Your favorites list is empty';

  @override
  String get tapTheHeartOnAProductTo =>
      'Tap the heart on a product to save it here.';

  @override
  String get browseProducts => 'Browse products';

  @override
  String get shopNotifications => 'Shop notifications';

  @override
  String get productUpdatesOffersAndAccountNotifications =>
      'Product updates, offers and account notifications';

  @override
  String get newNotification => 'New notification';

  @override
  String specialOfferOnProduct(Object id) {
    return 'Special offer on product #$id';
  }

  @override
  String get backInStockTapToSeeProduct =>
      'Back in stock! Tap to see product details and images.';

  @override
  String get seasonalFestivalUpdate => 'Seasonal festival update';

  @override
  String get todaySDiscountsAreLiveSeeThe =>
      'Today’s discounts are live. See the campaign details.';

  @override
  String get securityAndAccountUpdate => 'Security and account update';

  @override
  String get yourMembershipStatusAndPointsHaveBeen =>
      'Your membership status and points have been updated.';

  @override
  String get eventsErrorsAndDeepLinks => 'Events, errors and deep links';

  @override
  String get testADeepLink => 'Test a deep link';

  @override
  String get product => 'Product #42';

  @override
  String get festival => 'Festival';

  @override
  String get openLink => 'Open link';

  @override
  String get crashReportsCrashlytics => 'Crash reports (Crashlytics)';

  @override
  String get simulateAnError => 'Simulate an error';

  @override
  String get noErrorsRecordedYet => 'No errors recorded yet.';

  @override
  String get recordedEventsFirebaseAnalytics =>
      'Recorded events (Firebase Analytics)';

  @override
  String get noEventsRecordedYet => 'No events recorded yet.';

  @override
  String get notificationCenter => 'Notification center';

  @override
  String get markAllAsRead => 'Mark all as read';

  @override
  String get simulateANotification => 'Simulate a notification';

  @override
  String get productNotification => 'Product notification';

  @override
  String get generalNotification => 'General notification';

  @override
  String get accountNotification => 'Account notification';

  @override
  String get noNotifications => 'No notifications';

  @override
  String get useTheButtonsAboveToSimulateA =>
      'Use the buttons above to simulate a product, general or account notification.';

  @override
  String get todaySFlashSale => 'Today’s flash sale';

  @override
  String get limitedStockProductsWithSameDayShipping =>
      'Limited-stock products with same-day shipping.';

  @override
  String get iranShopAutumnFestival => 'Iran Shop autumn festival';

  @override
  String get exploreElectronicsHomeGoodsSportsAndTools =>
      'Explore electronics, home goods, sports and tools with detailed galleries.';

  @override
  String campaignCode(Object id) {
    return 'Campaign code: $id';
  }

  @override
  String get browseStoreProducts => 'Browse store products';

  @override
  String couldNotLoadProductDetails(Object error) {
    return 'Could not load product details: $error';
  }

  @override
  String couldNotLoadProducts(Object error) {
    return 'Could not load products: $error';
  }

  @override
  String couldNotSearchOrFilterProducts(Object error) {
    return 'Could not search or filter products: $error';
  }

  @override
  String get productDetails => 'Product details';

  @override
  String get productNotFoundSummary => 'Product not found';

  @override
  String get thisProductMayHaveBeenRemovedOr =>
      'This product may have been removed or the ID may be invalid.';

  @override
  String get couldNotLoadThisProduct => 'Could not load this product';

  @override
  String get removeFromFavorites => 'Remove from favorites';

  @override
  String get addToFavorites => 'Add to favorites';

  @override
  String images(Object count) {
    return '$count images';
  }

  @override
  String addedOn(Object date) {
    return 'Added on $date';
  }

  @override
  String get productDescription => 'Product description';

  @override
  String get specifications => 'Specifications';

  @override
  String get retailPrice => 'Retail price';

  @override
  String get addToCart => 'Add to cart';

  @override
  String galleryImages(Object count) {
    return 'Gallery ($count images)';
  }

  @override
  String get iranShop => 'Iran Shop';

  @override
  String productsPerPage(Object count) {
    return '$count products • 20 per page';
  }

  @override
  String get notifications => 'Notifications';

  @override
  String get firebaseEventsAndDeepLinks => 'Firebase events and deep links';

  @override
  String get searchProductsByName => 'Search products by name…';

  @override
  String get filter => 'Filter';

  @override
  String priceTo(Object low, Object high) {
    return 'Price: $low to $high';
  }

  @override
  String get newestFirst => 'Newest first';

  @override
  String get oldestFirst => 'Oldest first';

  @override
  String get lowestPrice => 'Lowest price';

  @override
  String get highestPrice => 'Highest price';

  @override
  String get removeFilters => 'Remove filters';

  @override
  String matchingProductCount(Object shown, Object total) {
    return 'Showing $shown of $total matching products';
  }

  @override
  String get unknownError => 'Unknown error';

  @override
  String get noProductsMatch => 'No products match';

  @override
  String get tryAnotherSearchCategoryOrPriceRange =>
      'Try another search, category or price range.';

  @override
  String get clearFilters => 'Clear filters';

  @override
  String endOfListProducts(Object count) {
    return 'End of list ($count products)';
  }

  @override
  String get filterAndSort => 'Filter and sort';

  @override
  String get clearAll => 'Clear all';

  @override
  String get sortBy => 'Sort by';

  @override
  String get categoriesSelectMultiple => 'Categories (select multiple)';

  @override
  String get priceRange => 'Price range';

  @override
  String from(Object price) {
    return 'From $price';
  }

  @override
  String to(Object price) {
    return 'To $price';
  }

  @override
  String get applyFilters => 'Apply filters';

  @override
  String get zoom => 'Zoom';

  @override
  String all(Object count) {
    return 'All ($count)';
  }

  @override
  String imagePosition(Object index, Object count) {
    return 'Image $index of $count';
  }
}
