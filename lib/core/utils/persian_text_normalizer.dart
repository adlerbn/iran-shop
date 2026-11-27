import 'package:shamsi_date/shamsi_date.dart';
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

String formatDateShort(DateTime date, {Locale? locale}) {
  final language = locale ?? appLanguage.value;
  final local = date.toLocal();
  final (year, month, day) = language.languageCode == 'fa'
      ? _jalaliParts(local)
      : (local.year, local.month, local.day);
  return displayDigits('$year/${month.toString().padLeft(2, '0')}/${day.toString().padLeft(2, '0')}', language);
}

(int, int, int) _jalaliParts(DateTime date) {
  final jalali = Jalali.fromDateTime(date);
  return (jalali.year, jalali.month, jalali.day);
}
