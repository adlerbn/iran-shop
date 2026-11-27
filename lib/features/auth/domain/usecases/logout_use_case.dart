import 'package:iran_shop_hub/core/analytics/analytics_service.dart';
import 'package:injectable/injectable.dart';
import 'package:iran_shop_hub/features/auth/domain/repositories/auth_repository.dart';

@injectable
class LogoutUseCase {
  const LogoutUseCase(this._source, this._analytics);
  final AnalyticsService _analytics;
  final AuthRepository _source;

  Future<void> call(String userId) async {
    await _source.logout();
    await _analytics.logAuthEvent(isLogin: false, userId: userId);
  }
}
