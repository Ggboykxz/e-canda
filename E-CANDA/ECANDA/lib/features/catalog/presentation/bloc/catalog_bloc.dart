import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../catalog/domain/entities/product_entity.dart';
import '../bloc/catalog_event.dart';
import '../bloc/catalog_state.dart';

class CatalogBloc extends Bloc<CatalogEvent, CatalogState> {
  CatalogBloc() : super(CatalogInitial()) {
    on<LoadProducts>(_onLoadProducts);
    on<LoadShops>(_onLoadShops);
    on<LoadCategories>(_onLoadCategories);
    on<SearchProducts>(_onSearchProducts);
    on<ApplyFilters>(_onApplyFilters);
    on<AddToCart>(_onAddToCart);
    on<RemoveFromCart>(_onRemoveFromCart);
    on<UpdateCartQuantity>(_onUpdateCartQuantity);
    on<ClearCart>(_onClearCart);
  }

  Future<void> _onLoadProducts(
    LoadProducts event,
    Emitter<CatalogState> emit,
  ) async {
    emit(CatalogLoading());
    try {
      // Simulated products - replace with Firebase call
      final products = List.generate(
        10,
        (index) => ProductEntity(
          id: 'p$index',
          shopId: 'shop${index % 3}',
          name: 'Produit ${index + 1}',
          description: 'Description du produit ${index + 1}',
          price: 5000 + (index * 2000),
          originalPrice: index % 2 == 0 ? 8000 + (index * 2000) : null,
          images: [],
          categoryId: 'cat${index % 5}',
          stock: 10 + index,
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
        ),
      );
      emit(CatalogLoaded(products: products));
    } catch (e) {
      emit(CatalogError(e.toString()));
    }
  }

  Future<void> _onLoadShops(
    LoadShops event,
    Emitter<CatalogState> emit,
  ) async {
    // Implement shop loading
  }

  Future<void> _onLoadCategories(
    LoadCategories event,
    Emitter<CatalogState> emit,
  ) async {
    // Implement category loading
  }

  Future<void> _onSearchProducts(
    SearchProducts event,
    Emitter<CatalogState> emit,
  ) async {
    if (state is CatalogLoaded) {
      final currentState = state as CatalogLoaded;
      final query = event.query.toLowerCase();
      final filtered = currentState.products
          .where((p) => p.name.toLowerCase().contains(query))
          .toList();
      emit(currentState.copyWith(products: filtered));
    }
  }

  Future<void> _onApplyFilters(
    ApplyFilters event,
    Emitter<CatalogState> emit,
  ) async {
    // Implement filter application
  }

  Future<void> _onAddToCart(
    AddToCart event,
    Emitter<CatalogState> emit,
  ) async {
    if (state is CatalogLoaded) {
      final currentState = state as CatalogLoaded;
      final existingIndex = currentState.cart
          .indexWhere((item) => item.product.id == event.product.id);

      if (existingIndex >= 0) {
        final updatedCart = List<CartItem>.from(currentState.cart);
        updatedCart[existingIndex] = updatedCart[existingIndex].copyWith(
          quantity: updatedCart[existingIndex].quantity + event.quantity,
        );
        emit(currentState.copyWith(cart: updatedCart));
      } else {
        emit(currentState.copyWith(
          cart: [
            ...currentState.cart,
            CartItem(product: event.product, quantity: event.quantity),
          ],
        ));
      }
    }
  }

  Future<void> _onRemoveFromCart(
    RemoveFromCart event,
    Emitter<CatalogState> emit,
  ) async {
    if (state is CatalogLoaded) {
      final currentState = state as CatalogLoaded;
      final updatedCart = currentState.cart
          .where((item) => item.product.id != event.productId)
          .toList();
      emit(currentState.copyWith(cart: updatedCart));
    }
  }

  Future<void> _onUpdateCartQuantity(
    UpdateCartQuantity event,
    Emitter<CatalogState> emit,
  ) async {
    if (state is CatalogLoaded) {
      final currentState = state as CatalogLoaded;
      final updatedCart = currentState.cart.map((item) {
        if (item.product.id == event.productId) {
          return item.copyWith(quantity: event.quantity);
        }
        return item;
      }).toList();
      emit(currentState.copyWith(cart: updatedCart));
    }
  }

  Future<void> _onClearCart(
    ClearCart event,
    Emitter<CatalogState> emit,
  ) async {
    if (state is CatalogLoaded) {
      final currentState = state as CatalogLoaded;
      emit(currentState.copyWith(cart: []));
    }
  }
}