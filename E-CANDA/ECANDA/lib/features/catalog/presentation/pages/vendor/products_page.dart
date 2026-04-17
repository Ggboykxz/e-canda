import 'package:flutter/material.dart';

class VendorProductsPage extends StatelessWidget {
  const VendorProductsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mes Produits')),
      body: ListView.builder(
        itemCount: 5, // Replace with actual product count
        itemBuilder: (context, index) {
          return ListTile(
            leading: const Icon(Icons.image, size: 40),
            title: Text('Produit ${index + 1}'),
            subtitle: const Text('En stock'),
            trailing: Text(
              '15,000 FCFA',
              style: Theme.of(context)
                  .textTheme
                  .bodyMedium
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {},
        label: const Text('Ajouter un produit'),
        icon: const Icon(Icons.add),
      ),
    );
  }
}