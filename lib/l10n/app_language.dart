import 'package:flutter/widgets.dart';
import 'package:iran_shop_hub/l10n/app_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';

export 'display_digits.dart';
export 'localized_context.dart';

final appLanguage = AppLanguage();

class AppLanguage extends ValueNotifier<Locale> {
  AppLanguage() : super(const Locale('fa', 'IR'));

  static const _key = 'app_language';
  AppLocalizations get strings => lookupAppLocalizations(value);

  void restore(SharedPreferences preferences) {
    value = preferences.getString(_key) == 'en'
        ? const Locale('en', 'US')
        : const Locale('fa', 'IR');
  }

  Future<void> select(Locale locale) async {
    value = locale;
    final preferences = await SharedPreferences.getInstance();
    await preferences.setString(_key, locale.languageCode);
  }
}
