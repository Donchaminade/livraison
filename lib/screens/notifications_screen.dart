import 'package:flutter/material.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text('Notifications'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(8.0),
        children: [
          _buildNotificationCard(
            theme,
            icon: Icons.wallet_giftcard,
            iconColor: Colors.green,
            title: 'Paiement Reçu',
            subtitle: 'Le paiement pour la course #A3520 a été ajouté à votre portefeuille.',
            time: 'il y a 5 min',
          ),
           _buildNotificationCard(
            theme,
            icon: Icons.local_shipping,
            iconColor: theme.primaryColor,
            title: 'Nouvelle Offre de Course',
            subtitle: 'Une nouvelle course est disponible près de votre position. Acceptez maintenant !',
            time: 'il y a 12 min',
          ),
           _buildNotificationCard(
            theme,
            icon: Icons.star_border,
            iconColor: Colors.blue,
            title: 'Nouvel Avis Reçu',
            subtitle: 'Un client vous a laissé un avis 5 étoiles.',
            time: 'il y a 1 heure',
          ),
           _buildNotificationCard(
            theme,
            icon: Icons.campaign_outlined,
            iconColor: Colors.purple,
            title: 'Annonce Système',
            subtitle: 'Une maintenance est prévue ce soir à 23h. Le service sera temporairement indisponible.',
            time: 'il y a 3 heures',
          ),
        ],
      ),
    );
  }

  Widget _buildNotificationCard(ThemeData theme, {required IconData icon, required Color iconColor, required String title, required String subtitle, required String time}) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: iconColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8)
              ),
              child: Icon(icon, color: iconColor, size: 24),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 4),
                  Text(subtitle, style: theme.textTheme.bodyMedium?.copyWith(color: Colors.black54)),
                ],
              ),
            ),
            const SizedBox(width: 8),
             Text(time, style: theme.textTheme.bodySmall?.copyWith(color: Colors.black38)),
          ],
        ),
      ),
    );
  }
}
