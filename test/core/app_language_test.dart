import 'package:flutter_test/flutter_test.dart';
import 'package:iran_shop_hub/l10n/app_language.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('defaults to Persian and restores the selected language', () async {
    SharedPreferences.setMockInitialValues({});
    final preferences = await SharedPreferences.getInstance();
    final language = AppLanguage()..restore(preferences);
    expect(language.strings.shop, 'فروشگاه');
    expect(language.strings.items(25), '۲۵ عدد');
    await language.select(const Locale('en', 'US'));
    final restored = AppLanguage()..restore(preferences);
    expect(restored.strings.shop, 'Shop');
    expect(restored.strings.items(25), '25 items');
    expect(displayDigits('M۲۰۵', restored.value), 'M205');
    expect(restored.strings.priceInTomans('1,000'), '1,000 tomans');
    await restored.select(const Locale('fa', 'IR'));
    language.restore(preferences);
    expect(language.strings.shop, 'فروشگاه');
  });
}
