import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../../core/constants/colors.dart';
import '../../../domain/entities/order_entity.dart';

class OrdersPage extends StatelessWidget {
  const OrdersPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Mes commandes'),
          bottom: const TabBar(
            tabs: [
              Tab(text: 'En cours'),
              Tab(text: 'Livrées'),
              Tab(text: 'Annulées'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _OrderList(status: OrderStatus.pending),
            _OrderList(status: OrderStatus.delivered),
            _OrderList(status: OrderStatus.cancelled),
          ],
        ),
      ),
    );
  }
}

class _OrderList extends StatelessWidget {
  final OrderStatus status;
  const _OrderList({required this.status});

  @override
  Widget build(BuildContext context) {
    // Replace with actual orders from Bloc
    final orders = List.generate(
      5,
      (index) => OrderEntity(
        id: 'order${index + 1}',
        userId: 'user1',
        shopId: 'shop1',
        products: [],
        total: 25000 + (index * 1000),
        status: status,
        deliveryAddress: '123, Rue de la Paix',
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      ),
    );

    return ListView.builder(
      itemCount: orders.length,
      itemBuilder: (context, index) {
        final order = orders[index];
        return Card(
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: ListTile(
            title: Text('Commande #${order.id.substring(0, 6)}'),
            subtitle: Text('Total: ${order.total} FCFA'),
            trailing: _OrderStatusChip(status: order.status),
            onTap: () => context.push('/client/order/${order.id}'),
          ),
        );
      },
    );
  }
}

class _OrderStatusChip extends StatelessWidget {
  final OrderStatus status;
  const _OrderStatusChip({required this.status});

  Color _getStatusColor(OrderStatus status) {
    switch (status) {
      case OrderStatus.pending:
        return AppColors.warning;
      case OrderStatus.processing:
        return AppColors.info;
      case OrderStatus.shipped:
        return AppColors.info;
      case OrderStatus.delivered:
        return AppColors.success;
      case OrderStatus.cancelled:
        return AppColors.error;
      default:
        return AppColors.textTertiary;
    }
  }

  String _getStatusText(OrderStatus status) {
    switch (status) {
      case OrderStatus.pending:
        return 'En attente';
      case OrderStatus.processing:
        return 'En traitement';
      case OrderStatus.shipped:
        return 'Expédiée';
      case OrderStatus.delivered:
        return 'Livrée';
      case OrderStatus.cancelled:
        return 'Annulée';
      default:
        return 'Inconnu';
    }
  }

  @override
  Widget build(BuildContext context) {
    final color = _getStatusColor(status);
    return Chip(
      label: Text(_getStatusText(status)),
      backgroundColor: color.withAlpha(50),
      labelStyle: TextStyle(color: color, fontWeight: FontWeight.bold),
    );
  }
}