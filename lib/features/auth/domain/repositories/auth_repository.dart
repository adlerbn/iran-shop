import 'package:iran_shop_hub/features/auth/domain/entities/user_profile.dart';

class DemoCredential {
  const DemoCredential({
    required this.email,
    required this.password,
    required this.label,
  });

  final String email;
  final String password;
  final String label;
}

abstract interface class AuthRepository {
  List<DemoCredential> get demoCredentials;

  Future<UserProfile?> getCurrentUser();

  Future<UserProfile> login({
    required String email,
    required String password,
  });

  Future<void> logout();
}
