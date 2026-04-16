import 'package:equatable/equatable.dart';

enum ProductStatus { active, inactive, outOfStock, pending, rejected }

class ProductEntity extends Equatable {
  final String id;
  final String shopId;
  final String name;
  final String description;
  final double price;
  final double? originalPrice;
  final List<String> images;
  final String categoryId;
  final String? subcategoryId;
  final int stock;
  final ProductStatus status;
  final double rating;
  final int totalReviews;
  final DateTime createdAt;
  final DateTime? updatedAt;
  final Map<String, dynamic>? specifications;

  const ProductEntity({
    required this.id,
    required this.shopId,
    required this.name,
    required this.description,
    required this.price,
    this.originalPrice,
    this.images = const [],
    required this.categoryId,
    this.subcategoryId,
    required this.stock,
    this.status = ProductStatus.active,
    this.rating = 0,
    this.totalReviews = 0,
    required this.createdAt,
    this.updatedAt,
    this.specifications,
  });

  bool get isOnSale => originalPrice != null && originalPrice! > price;
  
  double get discountPercentage {
    if (!isOnSale) return 0;
    return ((originalPrice! - price) / originalPrice! * 100);
  }

  bool get isInStock => stock > 0;

  String get mainImage => images.isNotEmpty ? images.first : '';

  ProductEntity copyWith({
    String? id,
    String? shopId,
    String? name,
    String? description,
    double? price,
    double? originalPrice,
    List<String>? images,
    String? categoryId,
    String? subcategoryId,
    int? stock,
    ProductStatus? status,
    double? rating,
    int? totalReviews,
    DateTime? createdAt,
    DateTime? updatedAt,
    Map<String, dynamic>? specifications,
  }) {
    return ProductEntity(
      id: id ?? this.id,
      shopId: shopId ?? this.shopId,
      name: name ?? this.name,
      description: description ?? this.description,
      price: price ?? this.price,
      originalPrice: originalPrice ?? this.originalPrice,
      images: images ?? this.images,
      categoryId: categoryId ?? this.categoryId,
      subcategoryId: subcategoryId ?? this.subcategoryId,
      stock: stock ?? this.stock,
      status: status ?? this.status,
      rating: rating ?? this.rating,
      totalReviews: totalReviews ?? this.totalReviews,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      specifications: specifications ?? this.specifications,
    );
  }

  @override
  List<Object?> get props => [
        id, shopId, name, description, price, originalPrice, images,
        categoryId, subcategoryId, stock, status, rating, totalReviews,
        createdAt, updatedAt, specifications,
      ];
}