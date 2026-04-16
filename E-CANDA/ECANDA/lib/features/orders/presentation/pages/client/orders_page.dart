import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/constants/colors.dart';
import '../../../../core/utils/formatters.dart';

class OrdersPage extends StatelessWidget {
  const OrdersPage({super.key});

  @override
  Widget build(BuildContext context) {
    final orders = List.generate(
      5,
      (index) => {
        'id': 'CMD${1000 + index}',
        'date': DateTime.now().subtract(Duration(days: index)),
        'total': 25000 + (index * 5000),
        'status': index == 0 ? 'En cours' : (index == 1 ? 'En attente' : 'Livre'),
        'items': 2 + index,
      },
    );

    return Scaffold(
      appBar: AppBar(title: const Text('Mes commandes')),
      body: DefaultTabController(
        length: 3,
        child: Column(
          children: [
            const TabBar(
              tabs: [
                Tab(text: 'Toutes'),
                Tab(text: 'En cours'),
                Tab(text: 'Historique'),
              ],
            ),
            Expanded(
              child: TabBarView(
                children: [
                  ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: orders.length,
                    itemBuilder: (context, index) {
                      final order = orders[index];
                      return _OrderCard(
                        id: order['id'] as String,
                        date: order['date'] as DateTime,
                        total: order['total'] as double,
                        status: order['status'] as String,
                        items: order['items'] as int,
                      );
                    },
                  ),
                  const Center(child: Text('En cours')),
                  ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: orders.length - 1,
                    itemBuilder: (context, index) {
                      final order = orders[index + 1];
                      return _OrderCard(
                        id: order['id'] as String,
                        date: order['date'] as DateTime,
                        total: order['total'] as double,
                        status: order['status'] as String,
                        items: order['items'] as int,
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _OrderCard extends StatelessWidget {
  final String id;
  final DateTime date;
  final double total;
  final String status;
  final int items;

  const _OrderCard({
    required this.id,
    required this.date,
    required this.total,
    required this.status,
    required this.items,
  });

  @override
  Widget build(BuildContext context) {
    Color statusColor;
    switch (status) {
      case 'En cours':
        statusColor = AppColors.info;
        break;
      case 'En attente':
        statusColor = AppColors.warning;
        break;
      case 'Livre':
        statusColor = AppColors.success;
        break;
      default:
        statusColor = AppColors.textSecondary;
    }

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(id, style: Theme.of(context).textTheme.titleMedium),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: statusColor.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(status, style: TextStyle(color: statusColor, fontWeight: FontWeight.bold, fontSize: 12)),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text('${items} produits', style: Theme.of(context).textTheme.bodySmall),
            const SizedBox(height: 4),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(Formatters.date(date), style: Theme.of(context).textTheme.bodySmall),
                Text(Formatters.currency(total), style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}