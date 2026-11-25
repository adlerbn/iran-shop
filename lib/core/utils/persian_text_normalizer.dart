import 'package:iran_shop_hub/l10n/app_language.dart';
import 'package:intl/intl.dart';

/// Normalizes Arabic/Persian character variants and trims whitespace for fast,
/// accurate SQLite search matching.
String normalizePersianSearch(String input) {
  return input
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

final NumberFormat _tomanFormatter = NumberFormat('#,###', 'en_US');

String formatPriceToman(int price) => appLanguage.strings.priceInTomans(_tomanFormatter.format(price));

String formatDateShort(DateTime date) {
  final y = date.year.toString();
  final m = date.month.toString().padLeft(2, '0');
  final d = date.day.toString().padLeft(2, '0');
  return '$y/$m/$d';
}
