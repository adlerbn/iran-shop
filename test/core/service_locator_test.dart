import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:iran_shop_hub/core/database/app_database.dart';
import 'package:iran_shop_hub/core/di/service_locator.dart';
import 'package:iran_shop_hub/features/products/domain/repositories/product_repository.dart';
import 'package:iran_shop_hub/features/products/presentation/bloc/product_list_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test(
    'bootstrap uses the supplied database and preserves DI lifetimes',
    () async {
      SharedPreferences.setMockInitialValues({});
      final db = AppDatabase(NativeDatabase.memory());
      addTearDown(db.close);
      addTearDown(getIt.reset);
      await configureDependencies(firebaseAvailable: false, customDatabase: db);

      expect(getIt<AppDatabase>(), same(db));
      final repository = getIt<ProductRepository>();
      expect(getIt<ProductRepository>(), same(repository));
      expect(await repository.getTotalProductCount(), 0);

      final first = getIt<ProductListBloc>();
      final second = getIt<ProductListBloc>();
      addTearDown(first.close);
      addTearDown(second.close);
      expect(first, isNot(same(second)));
    },
  );
}
