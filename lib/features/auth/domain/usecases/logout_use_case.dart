import 'package:injectable/injectable.dart';
import 'package:iran_shop_hub/features/auth/domain/repositories/auth_repository.dart';

@injectable
class LogoutUseCase {
  const LogoutUseCase(this._source);
  final AuthRepository _source;

  Future<void> call() => _source.logout();
}
