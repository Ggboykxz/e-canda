import 'package:equatable/equatable.dart';

enum UserRole { client, vendor, delivery, admin }

class UserEntity extends Equatable {
  final String id;
  final String email;
  final String? phone;
  final String firstName;
  final String lastName;
  final String? photoUrl;
  final UserRole role;
  final bool isEmailVerified;
  final bool isPhoneVerified;
  final bool isActive;
  final DateTime createdAt;
  final DateTime? updatedAt;
  final Address? defaultAddress;
  final List<Address> addresses;
  final double? rating;
  final int? totalOrders;

  const UserEntity({
    required this.id,
    required this.email,
    this.phone,
    required this.firstName,
    required this.lastName,
    this.photoUrl,
    required this.role,
    this.isEmailVerified = false,
    this.isPhoneVerified = false,
    this.isActive = true,
    required this.createdAt,
    this.updatedAt,
    this.defaultAddress,
    this.addresses = const [],
    this.rating,
    this.totalOrders,
  });

  String get fullName => '$firstName $lastName';

  String get initials {
    return '${firstName[0]}${lastName[0]}'.toUpperCase();
  }

  UserEntity copyWith({
    String? id,
    String? email,
    String? phone,
    String? firstName,
    String? lastName,
    String? photoUrl,
    UserRole? role,
    bool? isEmailVerified,
    bool? isPhoneVerified,
    bool? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
    Address? defaultAddress,
    List<Address>? addresses,
    double? rating,
    int? totalOrders,
  }) {
    return UserEntity(
      id: id ?? this.id,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      photoUrl: photoUrl ?? this.photoUrl,
      role: role ?? this.role,
      isEmailVerified: isEmailVerified ?? this.isEmailVerified,
      isPhoneVerified: isPhoneVerified ?? this.isPhoneVerified,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      defaultAddress: defaultAddress ?? this.defaultAddress,
      addresses: addresses ?? this.addresses,
      rating: rating ?? this.rating,
      totalOrders: totalOrders ?? this.totalOrders,
    );
  }

  @override
  List<Object?> get props => [
        id, email, phone, firstName, lastName, photoUrl, role,
        isEmailVerified, isPhoneVerified, isActive, createdAt, updatedAt,
        defaultAddress, addresses, rating, totalOrders,
      ];
}

class Address extends Equatable {
  final String id;
  final String label;
  final String street;
  final String? building;
  final String city;
  final String? district;
  final double latitude;
  final double longitude;
  final bool isDefault;

  const Address({
    required this.id,
    required this.label,
    required this.street,
    this.building,
    required this.city,
    this.district,
    required this.latitude,
    required this.longitude,
    this.isDefault = false,
  });

  String get fullAddress {
    final parts = <String>[street];
    if (building != null && building!.isNotEmpty) parts.add(building!);
    parts.add(city);
    if (district != null && district!.isNotEmpty) parts.add(district!);
    return parts.join(', ');
  }

  @override
  List<Object?> get props => [
        id, label, street, building, city, district, latitude, longitude, isDefault,
      ];
}

class AuthResult extends Equatable {
  final UserEntity user;
  final String? token;

  const AuthResult({required this.user, this.token});

  @override
  List<Object?> get props => [user, token];
}

class SignUpParams extends Equatable {
  final String email;
  final String password;
  final String firstName;
  final String lastName;
  final String? phone;
  final UserRole role;

  const SignUpParams({
    required this.email,
    required this.password,
    required this.firstName,
    required this.lastName,
    this.phone,
    this.role = UserRole.client,
  });

  @override
  List<Object?> get props => [email, password, firstName, lastName, phone, role];
}

class SignInParams extends Equatable {
  final String email;
  final String password;

  const SignInParams({required this.email, required this.password});

  @override
  List<Object?> get props => [email, password];
}

class UpdateProfileParams extends Equatable {
  final String? firstName;
  final String? lastName;
  final String? phone;
  final String? photoUrl;

  const UpdateProfileParams({
    this.firstName,
    this.lastName,
    this.phone,
    this.photoUrl,
  });

  @override
  List<Object?> get props => [firstName, lastName, phone, photoUrl];
}