import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../core/constants/colors.dart';
import '../../../../../features/catalog/presentation/bloc/catalog_bloc.dart';
import '../../../../../features/catalog/presentation/bloc/catalog_event.dart';
import '../../../../../features/catalog/presentation/bloc/catalog_state.dart';
import '../../../../../core/utils/formatters.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mon Panier')),
      body: BlocBuilder<CatalogBloc, CatalogState>(
        builder: (context, state) {
          if (state is CatalogLoaded) {
            if (state.cart.isEmpty) {
              return const Center(
                child: Text('Votre panier est vide'),
              );
            }
            return ListView.builder(
              itemCount: state.cart.length,
              itemBuilder: (context, index) {
                final cartItem = state.cart[index];
                return ListTile(
                  leading: const Icon(Icons.image, size: 40),
                  title: Text(cartItem.product.name),
                  subtitle: Text(Formatters.currency(cartItem.product.price)),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.remove),
                        onPressed: cartItem.quantity > 1
                            ? () {
                                context.read<CatalogBloc>().add(UpdateCartQuantity(cartItem.product, cartItem.quantity - 1));
                              }
                            : null,
                      ),
                      Text(cartItem.quantity.toString()),
                      IconButton(
                        icon: const Icon(Icons.add),
                        onPressed: () {
                          context.read<CatalogBloc>().add(UpdateCartQuantity(cartItem.product, cartItem.quantity + 1));
                        },
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete, color: AppColors.error),
                        onPressed: () {
                          context.read<CatalogBloc>().add(RemoveFromCart(cartItem.product));
                        },
                      ),
                    ],
                  ),
                );
              },
            );
          }
          return const Center(child: CircularProgressIndicator());
        },
      ),
      bottomNavigationBar: BlocBuilder<CatalogBloc, CatalogState>(
        builder: (context, state) {
          if (state is CatalogLoaded) {
            return Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.surface,
                boxShadow: [
                  BoxShadow(
                    color: AppColors.shadow,
                    blurRadius: 8,
                    offset: const Offset(0, -2),
                  ),
                ],
              ),
              child: SafeArea(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Total'),
                        Text(
                          Formatters.currency(state.cartTotal),
                          style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: state.cart.isNotEmpty ? () {} : null,
                        child: const Text('Passer la commande'),
                      ),
                    ),
                  ],
                ),
              ),
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }
}

class UpdateCartQuantity {
  final product;
  final int quantity;

  UpdateCartQuantity(this.product, this.quantity);
}

class RemoveFromCart {
  final product;

  RemoveFromCart(this.product);
}