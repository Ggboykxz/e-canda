import 'package:equatable/equatable.dart';

enum ShopStatus { pending, active, suspended, rejected }

class ShopEntity extends Equatable {
  final String id;
  final String vendorId;
  final String name;
  final String description;
  final String? logoUrl;
  final List<String> images;
  final String address;
  final String city;
  final String? district;
  final double latitude;
  final double longitude;
  final String phone;
  final String? email;
  final ShopStatus status;
  final double rating;
  final int totalProducts;
  final int totalOrders;
  final double deliveryFee;
  final double freeDeliveryThreshold;
  final bool isOpen;
  final String? openingHours;
  final DateTime createdAt;
  final DateTime? updatedAt;

  const ShopEntity({
    required this.id,
    required this.vendorId,
    required this.name,
    required this.description,
    this.logoUrl,
    this.images = const [],
    required this.address,
    required this.city,
    this.district,
    required this.latitude,
    required this.longitude,
    required this.phone,
    this.email,
    this.status = ShopStatus.pending,
    this.rating = 0,
    this.totalProducts = 0,
    this.totalOrders = 0,
    this.deliveryFee = 500,
    this.freeDeliveryThreshold = 25000,
    this.isOpen = true,
    this.openingHours,
    required this.createdAt,
    this.updatedAt,
  });

  bool get isActive => status == ShopStatus.active;
  
  bool get offersFreeDelivery => freeDeliveryThreshold > 0;

  ShopEntity copyWith({
    String? id,
    String? vendorId,
    String? name,
    String? description,
    String? logoUrl,
    List<String>? images,
    String? address,
    String? city,
    String? district,
    double? latitude,
    double? longitude,
    String? phone,
    String? email,
    ShopStatus? status,
    double? rating,
    int? totalProducts,
    int? totalOrders,
    double? deliveryFee,
    double? freeDeliveryThreshold,
    bool? isOpen,
    String? openingHours,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return ShopEntity(
      id: id ?? this.id,
      vendorId: vendorId ?? this.vendorId,
      name: name ?? this.name,
      description: description ?? this.description,
      logoUrl: logoUrl ?? this.logoUrl,
      images: images ?? this.images,
      address: address ?? this.address,
      city: city ?? this.city,
      district: district ?? this.district,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      phone: phone ?? this.phone,
      email: email ?? this.email,
      status: status ?? this.status,
      rating: rating ?? this.rating,
      totalProducts: totalProducts ?? this.totalProducts,
      totalOrders: totalOrders ?? this.totalOrders,
      deliveryFee: deliveryFee ?? this.deliveryFee,
      freeDeliveryThreshold: freeDeliveryThreshold ?? this.freeDeliveryThreshold,
      isOpen: isOpen ?? this.isOpen,
      openingHours: openingHours ?? this.openingHours,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  List<Object?> get props => [
        id, vendorId, name, description, logoUrl, images, address, city,
        district, latitude, longitude, phone, email, status, rating,
        totalProducts, totalOrders, deliveryFee, freeDeliveryThreshold,
        isOpen, openingHours, createdAt, updatedAt,
      ];
}

class CategoryEntity extends Equatable {
  final String id;
  final String name;
  final String? icon;
  final String? imageUrl;
  final String? parentId;
  final int order;
  final bool isActive;
  final DateTime createdAt;

  const CategoryEntity({
    required this.id,
    required this.name,
    this.icon,
    this.imageUrl,
    this.parentId,
    this.order = 0,
    this.isActive = true,
    required this.createdAt,
  });

  bool get isSubcategory => parentId != null;

  @override
  List<Object?> get props => [id, name, icon, imageUrl, parentId, order, isActive, createdAt];
}