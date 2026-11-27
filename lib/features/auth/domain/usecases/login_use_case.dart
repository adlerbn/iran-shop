import 'package:injectable/injectable.dart';
import 'package:iran_shop_hub/features/auth/domain/repositories/auth_repository.dart';
import 'package:iran_shop_hub/features/auth/domain/entities/user_profile.dart';

@injectable
class LoginUseCase {
  const LoginUseCase(this._source);
  final AuthRepository _source;

  Future<UserProfile> call({required String email, required String password}) =>
      _source.login(email: email, password: password);
}
