import 'package:flutter/material.dart';
import '../../../../../core/constants/colors.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mon profil')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            CircleAvatar(
              radius: 50,
              backgroundColor: AppColors.primaryLight,
              child: Text('JD', style: Theme.of(context).textTheme.headlineMedium?.copyWith(color: AppColors.primary)),
            ),
            const SizedBox(height: 16),
            Text('John Doe', style: Theme.of(context).textTheme.headlineSmall),
            Text('john.doe@email.com', style: Theme.of(context).textTheme.bodyMedium),
            const SizedBox(height: 24),
            Card(
              child: Column(
                children: [
                  ListTile(leading: const Icon(Icons.location_on), title: const Text('Addresses'), trailing: const Icon(Icons.chevron_right)),
                  const Divider(height: 1),
                  ListTile(leading: const Icon(Icons.payment), title: const Text('Moyens de paiement'), trailing: const Icon(Icons.chevron_right)),
                  const Divider(height: 1),
                  ListTile(leading: const Icon(Icons.notifications), title: const Text('Notifications'), trailing: const Icon(Icons.chevron_right)),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Card(
              child: Column(
                children: [
                  ListTile(leading: const Icon(Icons.help), title: const Text('Aide et support'), trailing: const Icon(Icons.chevron_right)),
                  const Divider(height: 1),
                  ListTile(leading: const Icon(Icons.description), title: const Text('Conditions d\'utilisation'), trailing: const Icon(Icons.chevron_right)),
                  const Divider(height: 1),
                  ListTile(leading: const Icon(Icons.privacy_tip), title: const Text('Politique de confidentialite'), trailing: const Icon(Icons.chevron_right)),
                ],
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.logout, color: AppColors.error),
                label: const Text('Deconnexion', style: TextStyle(color: AppColors.error)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}