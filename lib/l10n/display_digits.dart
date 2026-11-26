import 'dart:ui';

String displayDigits(Object value, Locale locale) {
  final zero = locale.languageCode == 'fa' ? 0x06F0 : 0x30;
  return value.toString().replaceAllMapped(RegExp('[0-9۰-۹٠-٩]'), (match) {
    final code = match[0]!.codeUnitAt(0);
    final digit = code >= 0x06F0
        ? code - 0x06F0
        : code >= 0x0660
        ? code - 0x0660
        : code - 0x30;
    return String.fromCharCode(zero + digit);
  });
}
