import 'package:flutter/material.dart';
import '../../../../../core/constants/colors.dart';

class DeliveryHomePage extends StatelessWidget {
  const DeliveryHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tableau de bord')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildHeader(context),
          const SizedBox(height: 24),
          _buildStatCards(context),
          const SizedBox(height: 24),
          _buildCurrentOrder(context),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Row(
      children: [
        const CircleAvatar(radius: 30, backgroundColor: AppColors.primaryLight),
        const SizedBox(width: 16),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Bienvenue, John!', style: Theme.of(context).textTheme.headlineSmall),
            Row(
              children: [
                const Icon(Icons.location_on, size: 16, color: AppColors.textSecondary),
                const SizedBox(width: 4),
                Text('En ligne', style: TextStyle(color: AppColors.textSecondary)),
              ],
            ),
          ],
        ),
        const Spacer(),
        Switch(value: true, onChanged: (value) {}),
      ],
    );
  }

  Widget _buildStatCards(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        _StatCard(label: 'Gains du jour', value: '25,000 F', icon: Icons.monetization_on),
        _StatCard(label: 'Livraisons', value: '5', icon: Icons.delivery_dining),
        _StatCard(label: 'Distance', value: '12 km', icon: Icons.map),
      ],
    );
  }

  Widget _buildCurrentOrder(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Livraison en cours', style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 12),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Row(
                  children: [
                    const Icon(Icons.store, color: AppColors.primary),
                    const SizedBox(width: 12),
                    const Text('Boutique ABC'),
                    const Spacer(),
                    TextButton(onPressed: () {}, child: const Text('Appeler')),
                  ],
                ),
                const Divider(),
                Row(
                  children: [
                    const Icon(Icons.person_pin_circle, color: AppColors.primary),
                    const SizedBox(width: 12),
                    const Text('Client XYZ'),
                    const Spacer(),
                    TextButton(onPressed: () {}, child: const Text('Appeler')),
                  ],
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {},
                    child: const Text('Voir les détails'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;

  const _StatCard({
    required this.label,
    required this.value,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, size: 32, color: AppColors.primary),
        const SizedBox(height: 8),
        Text(value, style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
        Text(label, style: Theme.of(context).textTheme.bodySmall),
      ],
    );
  }
}