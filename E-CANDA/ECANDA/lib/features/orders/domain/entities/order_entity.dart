import 'package:equatable/equatable.dart';
import '../../../catalog/domain/entities/product_entity.dart';

enum OrderStatus { pending, confirmed, processing, shipped, delivered, cancelled, returned }

class OrderEntity extends Equatable {
  final String id;
  final String userId;
  final List<OrderItemEntity> items;
  final double subtotal;
  final double deliveryFee;
  final double total;
  final OrderStatus status;
  final String paymentMethod;
  final String deliveryAddress;
  final double? deliveryLatitude;
  final double? deliveryLongitude;
  final DateTime createdAt;
  final DateTime? updatedAt;

  const OrderEntity({
    required this.id,
    required this.userId,
    required this.items,
    required this.subtotal,
    required this.deliveryFee,
    required this.total,
    this.status = OrderStatus.pending,
    required this.paymentMethod,
    required this.deliveryAddress,
    this.deliveryLatitude,
    this.deliveryLongitude,
    required this.createdAt,
    this.updatedAt,
  });

  @override
  List<Object?> get props => [
        id, userId, items, subtotal, deliveryFee, total, status, paymentMethod,
        deliveryAddress, deliveryLatitude, deliveryLongitude, createdAt, updatedAt,
      ];
}

class OrderItemEntity extends Equatable {
  final String productId;
  final String productName;
  final String productImage;
  final double price;
  final int quantity;

  const OrderItemEntity({
    required this.productId,
    required this.productName,
    required this.productImage,
    required this.price,
    required this.quantity,
  });

  factory OrderItemEntity.fromProduct(ProductEntity product, int quantity) {
    return OrderItemEntity(
      productId: product.id,
      productName: product.name,
      productImage: product.mainImage,
      price: product.price,
      quantity: quantity,
    );
  }

  @override
  List<Object?> get props => [productId, productName, productImage, price, quantity];
}