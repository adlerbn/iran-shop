import 'package:flutter/widgets.dart';
import 'package:iran_shop_hub/l10n/app_localizations.dart';

import 'package:iran_shop_hub/l10n/app_language.dart';

extension LocalizedContext on BuildContext {
  String digits(Object value) => displayDigits(
    value,
    Localizations.maybeLocaleOf(this) ?? appLanguage.value,
  );
  AppLocalizations get strings =>
      AppLocalizations.of(this) ?? appLanguage.strings;
}
