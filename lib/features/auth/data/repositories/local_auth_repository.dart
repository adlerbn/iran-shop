import 'package:iran_shop_hub/l10n/app_language.dart';
import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:iran_shop_hub/features/auth/domain/entities/user_profile.dart';
import 'package:iran_shop_hub/features/auth/domain/repositories/auth_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthException implements Exception {
  AuthException(this.message);

  final String message;

  @override
  String toString() => message;
}

class LocalAuthRepository implements AuthRepository {
  LocalAuthRepository({
    this._secureStorage,
    this._prefs,
  });

  final FlutterSecureStorage? _secureStorage;
  final SharedPreferences? _prefs;

  static const _sessionKey = 'iran_shop_hub_auth_user_v1';

  @override
  List<DemoCredential> get demoCredentials => [
        DemoCredential(
          email: 'ali@iranshop.ir',
          password: 'password123',
          label: appLanguage.strings.premiumUserAliRezaei,
        ),
        DemoCredential(
          email: 'sara@iranshop.ir',
          password: 'password123',
          label: appLanguage.strings.standardUserSaraMohammadi,
        ),
      ];

  @override
  Future<UserProfile?> getCurrentUser() async {
    String? raw;
    try {
      raw = await _secureStorage?.read(key: _sessionKey);
    } catch (_) {
      raw = null;
    }
    raw ??= _prefs?.getString(_sessionKey);
    if (raw == null || raw.isEmpty) return null;

    final map = jsonDecode(raw) as Map<String, dynamic>;
    return UserProfile(
      id: map['id'] as String,
      fullName: map['fullName'] as String,
      email: map['email'] as String,
      phone: map['phone'] as String,
      tierLabel: map['tierLabel'] as String,
      memberSince: DateTime.parse(map['memberSince'] as String),
    );
  }

  @override
  Future<UserProfile> login({
    required String email,
    required String password,
  }) async {
    final normalizedEmail = email.trim().toLowerCase();
    if (!normalizedEmail.contains('@') || password.trim().length < 6) {
      throw AuthException(appLanguage.strings.enterAValidEmailAddressAndA);
    }

    final user = switch (normalizedEmail) {
      'ali@iranshop.ir' => UserProfile(
          id: 'usr-ali-001',
          fullName: 'علی رضایی',
          email: 'ali@iranshop.ir',
          phone: '۰۹۱۲۳۴۵۶۷۸۹',
          tierLabel: appLanguage.strings.goldMember,
          memberSince: DateTime(2024, 5, 12),
        ),
      'sara@iranshop.ir' => UserProfile(
          id: 'usr-sara-002',
          fullName: 'سارا محمدی',
          email: 'sara@iranshop.ir',
          phone: '۰۹۳۵۱۲۳۴۵۶۷',
          tierLabel: appLanguage.strings.silverMember,
          memberSince: DateTime(2025, 2, 18),
        ),
      _ => UserProfile(
          id: 'usr-${normalizedEmail.hashCode.abs()}',
          fullName: normalizedEmail.split('@').first,
          email: normalizedEmail,
          phone: '۰۹۱۲۰۰۰۰۰۰۰',
          tierLabel: appLanguage.strings.newMember,
          memberSince: DateTime(2026, 11),
        ),
    };

    final payload = jsonEncode({
      'id': user.id,
      'fullName': user.fullName,
      'email': user.email,
      'phone': user.phone,
      'tierLabel': user.tierLabel,
      'memberSince': user.memberSince.toIso8601String(),
    });

    try {
      await _secureStorage?.write(key: _sessionKey, value: payload);
    } catch (_) {
      // Fallback handled below via SharedPreferences.
    }
    await _prefs?.setString(_sessionKey, payload);
    return user;
  }

  @override
  Future<void> logout() async {
    try {
      await _secureStorage?.delete(key: _sessionKey);
    } catch (_) {
      // Ignore secure storage error on unsupported test hosts.
    }
    await _prefs?.remove(_sessionKey);
  }
}
