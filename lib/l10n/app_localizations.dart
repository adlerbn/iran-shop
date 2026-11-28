// ignore_for_file: deprecated_member_use
import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_fa.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('fa'),
  ];

  /// No description provided for @stockLimit.
  ///
  /// In en, this message translates to:
  /// **'Maximum'**
  String get stockLimit;

  /// No description provided for @increaseQuantity.
  ///
  /// In en, this message translates to:
  /// **'Increase quantity'**
  String get increaseQuantity;

  /// No description provided for @decreaseQuantity.
  ///
  /// In en, this message translates to:
  /// **'Decrease quantity'**
  String get decreaseQuantity;

  /// No description provided for @removeItem.
  ///
  /// In en, this message translates to:
  /// **'Remove item'**
  String get removeItem;

  /// No description provided for @viewCart.
  ///
  /// In en, this message translates to:
  /// **'View cart'**
  String get viewCart;

  /// No description provided for @iranShopHub.
  ///
  /// In en, this message translates to:
  /// **'Iran Shop Hub'**
  String get iranShopHub;

  /// No description provided for @outOfStock.
  ///
  /// In en, this message translates to:
  /// **'Out of stock'**
  String get outOfStock;

  /// No description provided for @onlyLeft.
  ///
  /// In en, this message translates to:
  /// **'Only {stock} left'**
  String onlyLeft(int stock);

  /// No description provided for @lowStockLeft.
  ///
  /// In en, this message translates to:
  /// **'Low stock ({stock} left)'**
  String lowStockLeft(int stock);

  /// No description provided for @inStock.
  ///
  /// In en, this message translates to:
  /// **'In stock'**
  String get inStock;

  /// No description provided for @inStockAvailable.
  ///
  /// In en, this message translates to:
  /// **'In stock ({stock} available)'**
  String inStockAvailable(int stock);

  /// No description provided for @somethingWentWrong.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong'**
  String get somethingWentWrong;

  /// No description provided for @tryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get tryAgain;

  /// No description provided for @shop.
  ///
  /// In en, this message translates to:
  /// **'Shop'**
  String get shop;

  /// No description provided for @favorites.
  ///
  /// In en, this message translates to:
  /// **'Favorites'**
  String get favorites;

  /// No description provided for @cart.
  ///
  /// In en, this message translates to:
  /// **'Cart'**
  String get cart;

  /// No description provided for @account.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get account;

  /// No description provided for @myAccount.
  ///
  /// In en, this message translates to:
  /// **'My account'**
  String get myAccount;

  /// No description provided for @priceInTomans.
  ///
  /// In en, this message translates to:
  /// **'{amount} tomans'**
  String priceInTomans(Object amount);

  /// No description provided for @premiumUserAliRezaei.
  ///
  /// In en, this message translates to:
  /// **'Premium user (Ali Rezaei)'**
  String get premiumUserAliRezaei;

  /// No description provided for @standardUserSaraMohammadi.
  ///
  /// In en, this message translates to:
  /// **'Standard user (Sara Mohammadi)'**
  String get standardUserSaraMohammadi;

  /// No description provided for @enterAValidEmailAddressAndA.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email address and a password of at least 6 characters.'**
  String get enterAValidEmailAddressAndA;

  /// No description provided for @goldMember.
  ///
  /// In en, this message translates to:
  /// **'Gold member'**
  String get goldMember;

  /// No description provided for @silverMember.
  ///
  /// In en, this message translates to:
  /// **'Silver member'**
  String get silverMember;

  /// No description provided for @newMember.
  ///
  /// In en, this message translates to:
  /// **'New member'**
  String get newMember;

  /// No description provided for @signInToYourAccount.
  ///
  /// In en, this message translates to:
  /// **'Sign in to your account'**
  String get signInToYourAccount;

  /// No description provided for @signInToManageYourProfileAnd.
  ///
  /// In en, this message translates to:
  /// **'Sign in to manage your profile and see your account details. You will stay signed in when you reopen the app.'**
  String get signInToManageYourProfileAnd;

  /// No description provided for @accountSignIn.
  ///
  /// In en, this message translates to:
  /// **'Account sign-in'**
  String get accountSignIn;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// No description provided for @phoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Phone number'**
  String get phoneNumber;

  /// No description provided for @memberSince.
  ///
  /// In en, this message translates to:
  /// **'Member since'**
  String get memberSince;

  /// No description provided for @signOut.
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get signOut;

  /// No description provided for @favoriteProducts.
  ///
  /// In en, this message translates to:
  /// **'Favorite products'**
  String get favoriteProducts;

  /// No description provided for @products.
  ///
  /// In en, this message translates to:
  /// **'{count} products'**
  String products(int count);

  /// No description provided for @myCart.
  ///
  /// In en, this message translates to:
  /// **'My cart'**
  String get myCart;

  /// No description provided for @items.
  ///
  /// In en, this message translates to:
  /// **'{count} items'**
  String items(int count);

  /// No description provided for @receivedNotifications.
  ///
  /// In en, this message translates to:
  /// **'Received notifications'**
  String get receivedNotifications;

  /// No description provided for @unread.
  ///
  /// In en, this message translates to:
  /// **'{count} unread'**
  String unread(int count);

  /// No description provided for @view.
  ///
  /// In en, this message translates to:
  /// **'View'**
  String get view;

  /// No description provided for @firebaseEventsErrorsAndDeepLinks.
  ///
  /// In en, this message translates to:
  /// **'Firebase events, errors and deep links'**
  String get firebaseEventsErrorsAndDeepLinks;

  /// No description provided for @signInWithADemoAccount.
  ///
  /// In en, this message translates to:
  /// **'Sign in with a demo account'**
  String get signInWithADemoAccount;

  /// No description provided for @chooseADemoAccountBelowOrEnter.
  ///
  /// In en, this message translates to:
  /// **'Choose a demo account or enter its email and password.'**
  String get chooseADemoAccountBelowOrEnter;

  /// No description provided for @invalidCredentials.
  ///
  /// In en, this message translates to:
  /// **'Incorrect email or password.'**
  String get invalidCredentials;

  /// No description provided for @enterAValidEmailAddress.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email address'**
  String get enterAValidEmailAddress;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @useAtLeastCharacters.
  ///
  /// In en, this message translates to:
  /// **'Use at least 6 characters'**
  String get useAtLeastCharacters;

  /// No description provided for @signIn.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get signIn;

  /// No description provided for @addedToCartItems.
  ///
  /// In en, this message translates to:
  /// **'Added to cart ({count} items)'**
  String addedToCartItems(int count);

  /// No description provided for @cartQuantityUpdated.
  ///
  /// In en, this message translates to:
  /// **'Cart quantity updated'**
  String get cartQuantityUpdated;

  /// No description provided for @thisProductIsOutOfStock.
  ///
  /// In en, this message translates to:
  /// **'This product is out of stock.'**
  String get thisProductIsOutOfStock;

  /// No description provided for @youHaveSelectedAllAvailableUnits.
  ///
  /// In en, this message translates to:
  /// **'You have selected all {count} available units.'**
  String youHaveSelectedAllAvailableUnits(int count);

  /// No description provided for @productNotFound.
  ///
  /// In en, this message translates to:
  /// **'Product not found.'**
  String get productNotFound;

  /// No description provided for @orderQuantityCannotExceedTheUnitsAvailable.
  ///
  /// In en, this message translates to:
  /// **'Order quantity cannot exceed the {count} units available.'**
  String orderQuantityCannotExceedTheUnitsAvailable(int count);

  /// No description provided for @clearCart.
  ///
  /// In en, this message translates to:
  /// **'Clear cart'**
  String get clearCart;

  /// No description provided for @yourCartIsEmpty.
  ///
  /// In en, this message translates to:
  /// **'Your cart is empty'**
  String get yourCartIsEmpty;

  /// No description provided for @addProductsToYourCartYourItems.
  ///
  /// In en, this message translates to:
  /// **'Add products to your cart. Your items will be saved when you close the app.'**
  String get addProductsToYourCartYourItems;

  /// No description provided for @browseTheShop.
  ///
  /// In en, this message translates to:
  /// **'Browse the shop'**
  String get browseTheShop;

  /// No description provided for @unitPriceAndStock.
  ///
  /// In en, this message translates to:
  /// **'Stock: {stock} • Unit price: {price}'**
  String unitPriceAndStock(int stock, Object price);

  /// No description provided for @totalQuantity.
  ///
  /// In en, this message translates to:
  /// **'Total quantity'**
  String get totalQuantity;

  /// No description provided for @itemsSummary.
  ///
  /// In en, this message translates to:
  /// **'{count} items'**
  String itemsSummary(int count);

  /// No description provided for @orderTotal.
  ///
  /// In en, this message translates to:
  /// **'Order total'**
  String get orderTotal;

  /// No description provided for @demoOrderPlacedForItemsTotaling.
  ///
  /// In en, this message translates to:
  /// **'Demo order placed for {count} items totaling {amount}.'**
  String demoOrderPlacedForItemsTotaling(int count, Object amount);

  /// No description provided for @placeDemoOrder.
  ///
  /// In en, this message translates to:
  /// **'Place demo order'**
  String get placeDemoOrder;

  /// No description provided for @yourFavoritesListIsEmpty.
  ///
  /// In en, this message translates to:
  /// **'Your favorites list is empty'**
  String get yourFavoritesListIsEmpty;

  /// No description provided for @tapTheHeartOnAProductTo.
  ///
  /// In en, this message translates to:
  /// **'Tap the heart on a product to save it here.'**
  String get tapTheHeartOnAProductTo;

  /// No description provided for @browseProducts.
  ///
  /// In en, this message translates to:
  /// **'Browse products'**
  String get browseProducts;

  /// No description provided for @shopNotifications.
  ///
  /// In en, this message translates to:
  /// **'Shop notifications'**
  String get shopNotifications;

  /// No description provided for @productUpdatesOffersAndAccountNotifications.
  ///
  /// In en, this message translates to:
  /// **'Product updates, offers and account notifications'**
  String get productUpdatesOffersAndAccountNotifications;

  /// No description provided for @newNotification.
  ///
  /// In en, this message translates to:
  /// **'New notification'**
  String get newNotification;

  /// No description provided for @specialOfferOnProduct.
  ///
  /// In en, this message translates to:
  /// **'Special offer on product #{id}'**
  String specialOfferOnProduct(int id);

  /// No description provided for @backInStockTapToSeeProduct.
  ///
  /// In en, this message translates to:
  /// **'Back in stock! Tap to see product details and images.'**
  String get backInStockTapToSeeProduct;

  /// No description provided for @seasonalFestivalUpdate.
  ///
  /// In en, this message translates to:
  /// **'Seasonal festival update'**
  String get seasonalFestivalUpdate;

  /// No description provided for @todaySDiscountsAreLiveSeeThe.
  ///
  /// In en, this message translates to:
  /// **'Today’s discounts are live. See the campaign details.'**
  String get todaySDiscountsAreLiveSeeThe;

  /// No description provided for @securityAndAccountUpdate.
  ///
  /// In en, this message translates to:
  /// **'Security and account update'**
  String get securityAndAccountUpdate;

  /// No description provided for @yourMembershipStatusAndPointsHaveBeen.
  ///
  /// In en, this message translates to:
  /// **'Your membership status and points have been updated.'**
  String get yourMembershipStatusAndPointsHaveBeen;

  /// No description provided for @eventsErrorsAndDeepLinks.
  ///
  /// In en, this message translates to:
  /// **'Events, errors and deep links'**
  String get eventsErrorsAndDeepLinks;

  /// No description provided for @testADeepLink.
  ///
  /// In en, this message translates to:
  /// **'Test a deep link'**
  String get testADeepLink;

  /// No description provided for @product.
  ///
  /// In en, this message translates to:
  /// **'Product #42'**
  String get product;

  /// No description provided for @festival.
  ///
  /// In en, this message translates to:
  /// **'Festival'**
  String get festival;

  /// No description provided for @openLink.
  ///
  /// In en, this message translates to:
  /// **'Open link'**
  String get openLink;

  /// No description provided for @crashReportsCrashlytics.
  ///
  /// In en, this message translates to:
  /// **'Crash reports (Crashlytics)'**
  String get crashReportsCrashlytics;

  /// No description provided for @simulateAnError.
  ///
  /// In en, this message translates to:
  /// **'Simulate an error'**
  String get simulateAnError;

  /// No description provided for @noErrorsRecordedYet.
  ///
  /// In en, this message translates to:
  /// **'No errors recorded yet.'**
  String get noErrorsRecordedYet;

  /// No description provided for @recordedEventsFirebaseAnalytics.
  ///
  /// In en, this message translates to:
  /// **'Recorded events (Firebase Analytics)'**
  String get recordedEventsFirebaseAnalytics;

  /// No description provided for @noEventsRecordedYet.
  ///
  /// In en, this message translates to:
  /// **'No events recorded yet.'**
  String get noEventsRecordedYet;

  /// No description provided for @notificationCenter.
  ///
  /// In en, this message translates to:
  /// **'Notification center'**
  String get notificationCenter;

  /// No description provided for @markAllAsRead.
  ///
  /// In en, this message translates to:
  /// **'Mark all as read'**
  String get markAllAsRead;

  /// No description provided for @simulateANotification.
  ///
  /// In en, this message translates to:
  /// **'Simulate a notification'**
  String get simulateANotification;

  /// No description provided for @productNotification.
  ///
  /// In en, this message translates to:
  /// **'Product notification'**
  String get productNotification;

  /// No description provided for @generalNotification.
  ///
  /// In en, this message translates to:
  /// **'General notification'**
  String get generalNotification;

  /// No description provided for @accountNotification.
  ///
  /// In en, this message translates to:
  /// **'Account notification'**
  String get accountNotification;

  /// No description provided for @noNotifications.
  ///
  /// In en, this message translates to:
  /// **'No notifications'**
  String get noNotifications;

  /// No description provided for @useTheButtonsAboveToSimulateA.
  ///
  /// In en, this message translates to:
  /// **'Use the buttons above to simulate a product, general or account notification.'**
  String get useTheButtonsAboveToSimulateA;

  /// No description provided for @todaySFlashSale.
  ///
  /// In en, this message translates to:
  /// **'Today’s flash sale'**
  String get todaySFlashSale;

  /// No description provided for @limitedStockProductsWithSameDayShipping.
  ///
  /// In en, this message translates to:
  /// **'Limited-stock products with same-day shipping.'**
  String get limitedStockProductsWithSameDayShipping;

  /// No description provided for @iranShopAutumnFestival.
  ///
  /// In en, this message translates to:
  /// **'Iran Shop autumn festival'**
  String get iranShopAutumnFestival;

  /// No description provided for @exploreElectronicsHomeGoodsSportsAndTools.
  ///
  /// In en, this message translates to:
  /// **'Explore electronics, home goods, sports and tools with detailed galleries.'**
  String get exploreElectronicsHomeGoodsSportsAndTools;

  /// No description provided for @campaignCode.
  ///
  /// In en, this message translates to:
  /// **'Campaign code: {id}'**
  String campaignCode(Object id);

  /// No description provided for @browseStoreProducts.
  ///
  /// In en, this message translates to:
  /// **'Browse store products'**
  String get browseStoreProducts;

  /// No description provided for @couldNotLoadProductDetails.
  ///
  /// In en, this message translates to:
  /// **'Could not load product details: {error}'**
  String couldNotLoadProductDetails(Object error);

  /// No description provided for @couldNotLoadProducts.
  ///
  /// In en, this message translates to:
  /// **'Could not load products: {error}'**
  String couldNotLoadProducts(Object error);

  /// No description provided for @couldNotSearchOrFilterProducts.
  ///
  /// In en, this message translates to:
  /// **'Could not search or filter products: {error}'**
  String couldNotSearchOrFilterProducts(Object error);

  /// No description provided for @productDetails.
  ///
  /// In en, this message translates to:
  /// **'Product details'**
  String get productDetails;

  /// No description provided for @productNotFoundSummary.
  ///
  /// In en, this message translates to:
  /// **'Product not found'**
  String get productNotFoundSummary;

  /// No description provided for @thisProductMayHaveBeenRemovedOr.
  ///
  /// In en, this message translates to:
  /// **'This product may have been removed or the ID may be invalid.'**
  String get thisProductMayHaveBeenRemovedOr;

  /// No description provided for @couldNotLoadThisProduct.
  ///
  /// In en, this message translates to:
  /// **'Could not load this product'**
  String get couldNotLoadThisProduct;

  /// No description provided for @removeFromFavorites.
  ///
  /// In en, this message translates to:
  /// **'Remove from favorites'**
  String get removeFromFavorites;

  /// No description provided for @addToFavorites.
  ///
  /// In en, this message translates to:
  /// **'Add to favorites'**
  String get addToFavorites;

  /// No description provided for @images.
  ///
  /// In en, this message translates to:
  /// **'{count} images'**
  String images(int count);

  /// No description provided for @addedOn.
  ///
  /// In en, this message translates to:
  /// **'Added on {date}'**
  String addedOn(Object date);

  /// No description provided for @productDescription.
  ///
  /// In en, this message translates to:
  /// **'Product description'**
  String get productDescription;

  /// No description provided for @specifications.
  ///
  /// In en, this message translates to:
  /// **'Specifications'**
  String get specifications;

  /// No description provided for @retailPrice.
  ///
  /// In en, this message translates to:
  /// **'Retail price'**
  String get retailPrice;

  /// No description provided for @addToCart.
  ///
  /// In en, this message translates to:
  /// **'Add to cart'**
  String get addToCart;

  /// No description provided for @galleryImages.
  ///
  /// In en, this message translates to:
  /// **'Gallery ({count} images)'**
  String galleryImages(int count);

  /// No description provided for @iranShop.
  ///
  /// In en, this message translates to:
  /// **'Iran Shop'**
  String get iranShop;

  /// No description provided for @productsPerPage.
  ///
  /// In en, this message translates to:
  /// **'{count} products • 20 per page'**
  String productsPerPage(int count);

  /// No description provided for @notifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notifications;

  /// No description provided for @firebaseEventsAndDeepLinks.
  ///
  /// In en, this message translates to:
  /// **'Firebase events and deep links'**
  String get firebaseEventsAndDeepLinks;

  /// No description provided for @searchProductsByName.
  ///
  /// In en, this message translates to:
  /// **'Search products by name…'**
  String get searchProductsByName;

  /// No description provided for @filter.
  ///
  /// In en, this message translates to:
  /// **'Filter'**
  String get filter;

  /// No description provided for @priceTo.
  ///
  /// In en, this message translates to:
  /// **'Price: {low} to {high}'**
  String priceTo(Object low, Object high);

  /// No description provided for @newestFirst.
  ///
  /// In en, this message translates to:
  /// **'Newest first'**
  String get newestFirst;

  /// No description provided for @oldestFirst.
  ///
  /// In en, this message translates to:
  /// **'Oldest first'**
  String get oldestFirst;

  /// No description provided for @lowestPrice.
  ///
  /// In en, this message translates to:
  /// **'Lowest price'**
  String get lowestPrice;

  /// No description provided for @highestPrice.
  ///
  /// In en, this message translates to:
  /// **'Highest price'**
  String get highestPrice;

  /// No description provided for @removeFilters.
  ///
  /// In en, this message translates to:
  /// **'Remove filters'**
  String get removeFilters;

  /// No description provided for @matchingProductCount.
  ///
  /// In en, this message translates to:
  /// **'Showing {shown} of {total} matching products'**
  String matchingProductCount(int shown, int total);

  /// No description provided for @unknownError.
  ///
  /// In en, this message translates to:
  /// **'Unknown error'**
  String get unknownError;

  /// No description provided for @noProductsMatch.
  ///
  /// In en, this message translates to:
  /// **'No products match'**
  String get noProductsMatch;

  /// No description provided for @tryAnotherSearchCategoryOrPriceRange.
  ///
  /// In en, this message translates to:
  /// **'Try another search, category or price range.'**
  String get tryAnotherSearchCategoryOrPriceRange;

  /// No description provided for @clearFilters.
  ///
  /// In en, this message translates to:
  /// **'Clear filters'**
  String get clearFilters;

  /// No description provided for @endOfListProducts.
  ///
  /// In en, this message translates to:
  /// **'End of list ({count} products)'**
  String endOfListProducts(int count);

  /// No description provided for @filterAndSort.
  ///
  /// In en, this message translates to:
  /// **'Filter and sort'**
  String get filterAndSort;

  /// No description provided for @clearAll.
  ///
  /// In en, this message translates to:
  /// **'Clear all'**
  String get clearAll;

  /// No description provided for @sortBy.
  ///
  /// In en, this message translates to:
  /// **'Sort by'**
  String get sortBy;

  /// No description provided for @categoriesSelectMultiple.
  ///
  /// In en, this message translates to:
  /// **'Categories (select multiple)'**
  String get categoriesSelectMultiple;

  /// No description provided for @priceRange.
  ///
  /// In en, this message translates to:
  /// **'Price range'**
  String get priceRange;

  /// No description provided for @from.
  ///
  /// In en, this message translates to:
  /// **'From {price}'**
  String from(Object price);

  /// No description provided for @to.
  ///
  /// In en, this message translates to:
  /// **'To {price}'**
  String to(Object price);

  /// No description provided for @applyFilters.
  ///
  /// In en, this message translates to:
  /// **'Apply filters'**
  String get applyFilters;

  /// No description provided for @zoom.
  ///
  /// In en, this message translates to:
  /// **'Zoom'**
  String get zoom;

  /// No description provided for @all.
  ///
  /// In en, this message translates to:
  /// **'All ({count})'**
  String all(int count);

  /// No description provided for @imagePosition.
  ///
  /// In en, this message translates to:
  /// **'Image {index} of {count}'**
  String imagePosition(int index, int count);
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'fa'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'fa':
      return AppLocalizationsFa();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
