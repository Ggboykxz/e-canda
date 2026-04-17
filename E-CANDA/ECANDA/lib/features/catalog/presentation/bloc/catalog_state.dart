import 'package:equatable/equatable.dart';
import '../../domain/entities/product_entity.dart';
import '../../domain/entities/shop_entity.dart';
import '../../domain/entities/category_entity.dart';

abstract class CatalogState extends Equatable {
  const CatalogState();
  @override
  List<Object?> get props => [];
}

class CatalogInitial extends CatalogState {}

class CatalogLoading extends CatalogState {}

class CatalogLoaded extends CatalogState {
  final List<ProductEntity> products;
  final List<ShopEntity> shops;
  final List<CategoryEntity> categories;
  final List<CartItem> cart;

  const CatalogLoaded({
    this.products = const [],
    this.shops = const [],
    this.categories = const [],
    this.cart = const [],
  });

  double get cartTotal => cart.fold(0, (sum, item) => sum + item.total);
  int get cartCount => cart.fold(0, (sum, item) => sum + item.quantity);

  CatalogLoaded copyWith({
    List<ProductEntity>? products,
    List<ShopEntity>? shops,
    List<CategoryEntity>? categories,
    List<CartItem>? cart,
  }) {
    return CatalogLoaded(
      products: products ?? this.products,
      shops: shops ?? this.shops,
      categories: categories ?? this.categories,
      cart: cart ?? this.cart,
    );
  }

  @override
  List<Object?> get props => [products, shops, categories, cart];
}

class CatalogError extends CatalogState {
  final String message;
  const CatalogError(this.message);
  @override
  List<Object?> get props => [message];
}

class CartItem extends Equatable {
  final ProductEntity product;
  final int quantity;

  const CartItem({required this.product, this.quantity = 1});

  double get total => product.price * quantity;

  CartItem copyWith({ProductEntity? product, int? quantity}) {
    return CartItem(
      product: product ?? this.product,
      quantity: quantity ?? this.quantity,
    );
  }

  @override
  List<Object?> get props => [product, quantity];
}