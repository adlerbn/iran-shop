import 'package:iran_shop_hub/l10n/app_language.dart';

import 'dart:ui';

import 'package:intl/intl.dart';

/// Normalizes Arabic/Persian character variants and trims whitespace for fast,
/// accurate SQLite search matching.
String normalizePersianSearch(String input) {
  return displayDigits(input, const Locale('en'))
      .trim()
      .toLowerCase()
      .replaceAll('ي', 'ی')
      .replaceAll('ى', 'ی')
      .replaceAll('ئ', 'ی')
      .replaceAll('ك', 'ک')
      .replaceAll('ة', 'ه')
      .replaceAll('أ', 'ا')
      .replaceAll('إ', 'ا')
      .replaceAll('آ', 'ا')
      .replaceAll(RegExp(r'\s+'), ' ');
}

final Map<String, NumberFormat> _priceFormats = {
  for (final language in ['fa', 'en'])
    language: NumberFormat.decimalPattern(language),
};

String formatPriceAmount(int price, Locale locale) =>
    _priceFormats[locale.languageCode]!.format(price);

String formatPriceToman(int price) => appLanguage.strings.priceInTomans(
  formatPriceAmount(price, appLanguage.value),
);

String formatDateShort(DateTime date) {
  final y = date.year.toString();
  final m = date.month.toString().padLeft(2, '0');
  final d = date.day.toString().padLeft(2, '0');
  return displayDigits('$y/$m/$d', appLanguage.value);
}
