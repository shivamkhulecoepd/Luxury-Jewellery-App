import 'package:equatable/equatable.dart';

/// User model
class User extends Equatable {
  final String id;
  final String name;
  final String phone;
  final String? email;
  final String? gender;
  final int loyaltyPoints;
  final String membershipTier;
  final List<Address> savedAddresses;
  final DateTime createdAt;

  const User({
    required this.id,
    required this.name,
    required this.phone,
    this.email,
    this.gender,
    this.loyaltyPoints = 0,
    this.membershipTier = 'Silver',
    this.savedAddresses = const [],
    required this.createdAt,
  });

  User copyWith({
    String? name,
    String? phone,
    String? email,
    String? gender,
    int? loyaltyPoints,
    String? membershipTier,
    List<Address>? savedAddresses,
  }) {
    return User(
      id: id,
      name: name ?? this.name,
      phone: phone ?? this.phone,
      email: email ?? this.email,
      gender: gender ?? this.gender,
      loyaltyPoints: loyaltyPoints ?? this.loyaltyPoints,
      membershipTier: membershipTier ?? this.membershipTier,
      savedAddresses: savedAddresses ?? this.savedAddresses,
      createdAt: createdAt,
    );
  }

  @override
  List<Object?> get props => [id, name, phone, email, gender, loyaltyPoints, membershipTier, savedAddresses, createdAt];
}

/// Address model
class Address extends Equatable {
  final String id;
  final String label;
  final String fullName;
  final String phone;
  final String line1;
  final String? line2;
  final String city;
  final String state;
  final String pincode;
  final double? geoLat;
  final double? geoLng;
  final bool isDefault;

  const Address({
    required this.id,
    required this.label,
    required this.fullName,
    required this.phone,
    required this.line1,
    this.line2,
    required this.city,
    required this.state,
    required this.pincode,
    this.geoLat,
    this.geoLng,
    this.isDefault = false,
  });

  String get fullAddress => '$line1${line2 != null ? ', $line2' : ''}, $city, $state $pincode';

  @override
  List<Object?> get props => [id, label, fullName, phone, line1, line2, city, state, pincode, geoLat, geoLng, isDefault];
}
