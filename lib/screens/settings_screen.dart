import 'package:flutter/material.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _newDeliveryNotif = true;
  bool _promotionalNotif = true;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text('Paramètres'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          _buildSectionTitle(theme, 'Informations Personnelles'),
          const SizedBox(height: 12),
          _buildProfileInfoCard(),
          const SizedBox(height: 24),
           _buildSectionTitle(theme, 'Préférences de notification'),
          const SizedBox(height: 12),
          _buildNotificationsCard(),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(ThemeData theme, String title) {
    return Text(
      title,
      style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold, color: Colors.black54),
    );
  }

  Widget _buildProfileInfoCard() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextFormField(
              initialValue: 'Alex Dupont',
              decoration: const InputDecoration(
                labelText: 'Nom complet',
                prefixIcon: Icon(Icons.person_outline),
              ),
            ),
            const SizedBox(height: 16),
             TextFormField(
              initialValue: '+33 6 12 34 56 78',
              decoration: const InputDecoration(
                labelText: 'Numéro de téléphone',
                prefixIcon: Icon(Icons.phone_outlined),
              ),
            ),
             const SizedBox(height: 24),
             ElevatedButton(onPressed: (){
                Navigator.of(context).pop();
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Profil mis à jour !'), backgroundColor: Colors.green),
                );
             }, child: const Text('Enregistrer les modifications'))
          ],
        ),
      ),
    );
  }

    Widget _buildNotificationsCard() {
    return Card(
      child: Column(
        children: [
           SwitchListTile(
            title: const Text('Nouvelles courses'),
            subtitle: const Text('Recevoir une alerte pour les nouvelles courses disponibles.'),
            value: _newDeliveryNotif,
            onChanged: (bool value) {
              setState(() {
                _newDeliveryNotif = value;
              });
            },
          ),
          const Divider(height: 1),
           SwitchListTile(
            title: const Text('Promotions et actualités'),
            subtitle: const Text('Recevoir les annonces et les offres spéciales.'),
            value: _promotionalNotif,
            onChanged: (bool value) {
              setState(() {
                _promotionalNotif = value;
              });
            },
          ),
        ],
      ),
    );
  }
}
