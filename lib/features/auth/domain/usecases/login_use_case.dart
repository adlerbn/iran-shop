import 'package:iran_shop_hub/core/analytics/analytics_service.dart';
import 'package:injectable/injectable.dart';
import 'package:iran_shop_hub/features/auth/domain/repositories/auth_repository.dart';
import 'package:iran_shop_hub/features/auth/domain/entities/user_profile.dart';

@injectable
class LoginUseCase {
  const LoginUseCase(this._source, this._analytics);
  final AnalyticsService _analytics;
  final AuthRepository _source;

  Future<UserProfile?> call({
    required String email,
    required String password,
  }) async {
    final user = await _source.login(email: email, password: password);
    if (user == null) return null;
    await _analytics.logAuthEvent(isLogin: true, userId: user.id);
    return user;
  }
}
