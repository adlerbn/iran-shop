import 'package:iran_shop_hub/features/auth/domain/entities/user_profile.dart';
import 'package:iran_shop_hub/features/auth/domain/entities/demo_credential.dart';

export '../entities/demo_credential.dart';

abstract interface class AuthRepository {
  List<DemoCredential> get demoCredentials;

  Future<UserProfile?> getCurrentUser();

  Future<UserProfile?> login({
    required String email,
    required String password,
  });

  Future<void> logout();
}
