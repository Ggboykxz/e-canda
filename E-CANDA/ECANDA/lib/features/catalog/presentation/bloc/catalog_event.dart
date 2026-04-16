import 'package:equatable/equatable.dart';
import '../../../catalog/domain/entities/product_entity.dart';

abstract class CatalogEvent extends Equatable {
  const CatalogEvent();
  @override
  List<Object?> get props => [];
}

class LoadProducts extends CatalogEvent {
  final String? categoryId;
  const LoadProducts({this.categoryId});
  @override
  List<Object?> get props => [categoryId];
}

class LoadShops extends CatalogEvent {
  final double? latitude;
  final double? longitude;
  const LoadShops({this.latitude, this.longitude});
  @override
  List<Object?> get props => [latitude, longitude];
}

class LoadCategories extends CatalogEvent {
  const LoadCategories();
}

class SearchProducts extends CatalogEvent {
  final String query;
  const SearchProducts(this.query);
  @override
  List<Object?> get props => [query];
}

class ApplyFilters extends CatalogEvent {
  final String category;
  final String sortBy;
  final double minPrice;
  final double maxPrice;
  const ApplyFilters({
    required this.category,
    required this.sortBy,
    required this.minPrice,
    required this.maxPrice,
  });
  @override
  List<Object?> get props => [category, sortBy, minPrice, maxPrice];
}

class AddToCart extends CatalogEvent {
  final ProductEntity product;
  final int quantity;
  const AddToCart({required this.product, this.quantity = 1});
  @override
  List<Object?> get props => [product, quantity];
}

class RemoveFromCart extends CatalogEvent {
  final String productId;
  const RemoveFromCart(this.productId);
  @override
  List<Object?> get props => [productId];
}

class UpdateCartQuantity extends CatalogEvent {
  final String productId;
  final int quantity;
  const UpdateCartQuantity({required this.productId, required this.quantity});
  @override
  List<Object?> get props => [productId, quantity];
}

class ClearCart extends CatalogEvent {
  const ClearCart();
}