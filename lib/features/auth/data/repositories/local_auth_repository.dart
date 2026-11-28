import 'package:iran_shop_hub/l10n/app_language.dart';

import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:iran_shop_hub/features/auth/domain/entities/user_profile.dart';
import 'package:iran_shop_hub/features/auth/domain/repositories/auth_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LocalAuthRepository implements AuthRepository {
  LocalAuthRepository({
    this._secureStorage,
    this._prefs,
    this._sessionKey = 'iran_shop_hub_auth_user_v2',
  });

  final FlutterSecureStorage? _secureStorage;
  final SharedPreferences? _prefs;

  final String _sessionKey;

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

    final Object? decoded;
    try {
      decoded = jsonDecode(raw);
    } on FormatException {
      return null;
    }
    if (decoded case {
      'id': final String id,
      'fullName': final String name,
      'email': final String email,
      'phone': final String phone,
      'tierLabel': final String tier,
      'memberSince': final String since,
    }) {
      final date = DateTime.tryParse(since);
      if (name.trim().isNotEmpty && date != null) {
        return UserProfile(
          id: id,
          fullName: name,
          email: email,
          phone: phone,
          tierLabel: tier,
          memberSince: date,
        );
      }
    }
    return null;
  }

  @override
  Future<UserProfile?> login({
    required String email,
    required String password,
  }) async {
    final normalizedEmail = email.trim().toLowerCase();
    if (!demoCredentials.any(
      (account) =>
          account.email == normalizedEmail && account.password == password,
    )) {
      return null;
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
      _ => null,
    };

    if (user == null) return null;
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
