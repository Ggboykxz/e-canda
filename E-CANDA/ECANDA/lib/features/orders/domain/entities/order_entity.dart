import 'package:equatable/equatable.dart';
import '../../catalog/domain/entities/product_entity.dart';

enum OrderStatus {
  pending,
  confirmed,
  preparing,
  readyForPickup,
  pickedUp,
  inTransit,
  delivered,
  cancelled,
  refunded,
}

enum PaymentMethod { moovMoney, airtelMoney, cash, card }

class CartItemEntity extends Equatable {
  final String id;
  final ProductEntity product;
  final int quantity;
  final double price;

  const CartItemEntity({
    required this.id,
    required this.product,
    required this.quantity,
    required this.price,
  });

  double get total => price * quantity;

  @override
  List<Object?> get props => [id, product, quantity, price];
}

class CartEntity extends Equatable {
  final String id;
  final String userId;
  final List<CartItemEntity> items;
  final String? shopId;
  final DateTime updatedAt;

  const CartEntity({
    required this.id,
    required this.userId,
    this.items = const [],
    this.shopId,
    required this.updatedAt,
  });

  double get subtotal => items.fold(0, (sum, item) => sum + item.total);
  
  int get totalItems => items.fold(0, (sum, item) => sum + item.quantity);
  
  bool get isEmpty => items.isEmpty;

  @override
  List<Object?> get props => [id, userId, items, shopId, updatedAt];
}

class OrderEntity extends Equatable {
  final String id;
  final String userId;
  final String? shopId;
  final String? deliveryId;
  final List<CartItemEntity> items;
  final double subtotal;
  final double deliveryFee;
  final double total;
  final OrderStatus status;
  final String deliveryAddress;
  final double deliveryLatitude;
  final double deliveryLongitude;
  final PaymentMethod paymentMethod;
  final String? paymentStatus;
  final String? notes;
  final DateTime createdAt;
  final DateTime? updatedAt;

  const OrderEntity({
    required this.id,
    required this.userId,
    this.shopId,
    this.deliveryId,
    this.items = const [],
    required this.subtotal,
    required this.deliveryFee,
    required this.total,
    this.status = OrderStatus.pending,
    required this.deliveryAddress,
    required this.deliveryLatitude,
    required this.deliveryLongitude,
    required this.paymentMethod,
    this.paymentStatus,
    this.notes,
    required this.createdAt,
    this.updatedAt,
  });

  bool get isPending => status == OrderStatus.pending;
  bool get isCancelled => status == OrderStatus.cancelled;
  bool get isDelivered => status == OrderStatus.delivered;

  @override
  List<Object?> get props => [
        id, userId, shopId, deliveryId, items, subtotal, deliveryFee,
        total, status, deliveryAddress, deliveryLatitude,
        deliveryLongitude, paymentMethod, paymentStatus, notes,
        createdAt, updatedAt,
      ];
}