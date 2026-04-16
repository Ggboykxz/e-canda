import 'package:flutter/material.dart';
import '../../../../core/constants/colors.dart';

class DeliveryHomePage extends StatefulWidget {
  const DeliveryHomePage({super.key});

  @override
  State<DeliveryHomePage> createState() => _DeliveryHomePageState();
}

class _DeliveryHomePageState extends State<DeliveryHomePage> {
  bool _isOnline = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Livreur ECANDA'),
        actions: [
          IconButton(icon: const Icon(Icons.notifications), onPressed: () {}),
        ],
      ),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            color: _isOnline ? AppColors.success.withOpacity(0.2) : AppColors.error.withOpacity(0.2),
            child: Row(
              children: [
                Icon(_isOnline ? Icons.circle : Icons.circle_outlined, color: _isOnline ? AppColors.success : AppColors.error, size: 16),
                const SizedBox(width: 8),
                Text(_isOnline ? 'En ligne' : 'Hors ligne', style: TextStyle(color: _isOnline ? AppColors.success : AppColors.error, fontWeight: FontWeight.bold)),
                const Spacer(),
                Switch(value: _isOnline, onChanged: (v) => setState(() => _isOnline = v)),
              ],
            ),
          ),
          Expanded(
            child: DefaultTabController(
              length: 2,
              child: Column(
                children: [
                  const TabBar(tabs: [Tab(text: 'Nouvelles'), Tab(text: 'Actives')]),
                  Expanded(
                    child: TabBarView(
                      children: [
                        _DeliveryList(),_DeliveryList(),],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.delivery_dining), label: 'Livraisons'),
          BottomNavigationBarItem(icon: Icon(Icons.history), label: 'Historique'),
          BottomNavigationBarItem(icon: Icon(Icons.account_wallet), label: 'Revenus'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profil'),
        ],
      ),
    );
  }
}

class _DeliveryList extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final deliveries = List.generate(5, (i) => {'id': 'LIV${1000 + i}', 'distance': '${2 + i} km', 'price': '${2000 + i * 500} XAF', 'address': 'Adresse de livraison ${i + 1}'});
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: deliveries.length,
      itemBuilder: (context, index) {
        final delivery = deliveries[index];
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                  Text(delivery['id']!, style: Theme.of(context).textTheme.titleMedium),
                  Text(delivery['price']!, style: Theme.of(context).textTheme.titleMedium?.copyWith(color: AppColors.success, fontWeight: FontWeight.bold)),
                ]),
                const SizedBox(height: 8),
                Row(children: [const Icon(Icons.location_on, size: 16, color: AppColors.textSecondary), const SizedBox(width: 4), Text(delivery['address']!, style: Theme.of(context).textTheme.bodySmall)]),
                const SizedBox(height: 4),
                Row(children: [const Icon(Icons.directions, size: 16, color: AppColors.textSecondary), const SizedBox(width: 4), Text(delivery['distance']!, style: Theme.of(context).textTheme.bodySmall)]),
                const SizedBox(height: 12),
                SizedBox(width: double.infinity, child: ElevatedButton(onPressed: () {}, child: const Text('Accepter'))),
              ],
            ),
          ),
        );
      },
    );
  }
}