import 'package:flutter/material.dart';
import '../../../../../core/constants/colors.dart';

class AdminDashboardPage extends StatelessWidget {
  const AdminDashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Admin ECANDA')),
      drawer: const Drawer(
        child: Column(children: [
          UserAccountsDrawerHeader(accountName: Text('Admin'), accountEmail: Text('admin@ecanda.ga')),
          ListTile(leading: Icon(Icons.dashboard), title: Text('Dashboard')),
          ListTile(leading: Icon(Icons.people), title: Text('Utilisateurs')),
          ListTile(leading: Icon(Icons.store), title: Text('Vendeurs')),
          ListTile(leading: Icon(Icons.local_shipping), title: Text('Livreurs')),
          ListTile(leading: Icon(Icons.category), title: Text('Categories')),
          ListTile(leading: Icon(Icons.settings), title: Text('Parametres')),
        ]),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Vue d\'ensemble', style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 16),
            Row(children: [
              _StatCard(title: 'Utilisateurs', value: '1,234', icon: Icons.people, color: AppColors.primary),
              const SizedBox(width: 12),
              _StatCard(title: 'Vendeurs', value: '156', icon: Icons.store, color: AppColors.secondary),
            ]),
            const SizedBox(height: 12),
            Row(children: [
              _StatCard(title: 'Livreurs', value: '45', icon: Icons.delivery_dining, color: AppColors.info),
              const SizedBox(width: 12),
              _StatCard(title: 'Commandes', value: '890', icon: Icons.shopping_bag, color: AppColors.warning),
            ]),
            const SizedBox(height: 24),
            Text('Dernieres commandes', style: Theme.of(context).textTheme.titleLarge),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: 5,
              itemBuilder: (context, index) => ListTile(
                leading: CircleAvatar(child: Text('C${index + 1}')),
                title: Text('Commande #${1000 + index}'),
                subtitle: Text('John Doe'),
                trailing: Text('${15000 + index * 1000} XAF'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color color;
  const _StatCard({required this.title, required this.value, required this.icon, required this.color});
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(12), boxShadow: [BoxShadow(color: AppColors.shadow, blurRadius: 8)]),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Icon(icon, color: color),
          const SizedBox(height: 12),
          Text(value, style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
          Text(title, style: Theme.of(context).textTheme.bodySmall),
        ]),
      ),
    );
  }
}