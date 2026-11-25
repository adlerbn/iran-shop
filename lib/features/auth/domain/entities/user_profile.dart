import 'package:equatable/equatable.dart';

class UserProfile extends Equatable {
  const UserProfile({
    required this.id,
    required this.fullName,
    required this.email,
    required this.phone,
    required this.tierLabel,
    required this.memberSince,
  });

  final String id;
  final String fullName;
  final String email;
  final String phone;
  final String tierLabel;
  final DateTime memberSince;

  @override
  List<Object?> get props => [id, fullName, email, phone, tierLabel, memberSince];
}
