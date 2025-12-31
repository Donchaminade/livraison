import 'package:flutter/material.dart';
import 'package:livraison/screens/delivery_history_screen.dart';
import 'package:livraison/screens/login_screen.dart';

import 'package:livraison/screens/settings_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text('Mon Profil'),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(vertical: 16.0),
        children: [
          _buildProfileHeader(theme),
          const SizedBox(height: 24),
          _buildStatsRow(),
          const SizedBox(height: 16),
          _buildMenuList(context),
        ],
      ),
    );
  }

  Widget _buildProfileHeader(ThemeData theme) {
    return Column(
      children: [
        const CircleAvatar(
          radius: 50,
          backgroundColor: Colors.white,
          child: Text('A', style: TextStyle(fontSize: 50)),
        ),
        const SizedBox(height: 12),
        Text('Alex Dupont', style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
        Text('Champion #123', style: theme.textTheme.titleMedium?.copyWith(color: Colors.black54)),
      ],
    );
  }

  Widget _buildStatsRow() {
    return IntrinsicHeight(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _buildStat(title: 'Note', value: '4.9 ★'),
          const VerticalDivider(),
          _buildStat(title: 'Courses', value: '1,258'),
           const VerticalDivider(),
          _buildStat(title: 'Depuis', value: '2023'),
        ],
      ),
    );
  }

  Widget _buildStat({required String title, required String value}) {
     return Column(
      children: [
        Text(title, style: const TextStyle(color: Colors.black54, fontSize: 14)),
        const SizedBox(height: 4),
        Text(value, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
      ],
    );
  }

  Widget _buildMenuList(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Card(
        child: Column(
          children: [
            _buildMenuTile(
              context,
              icon: Icons.history_outlined,
              title: 'Historique des courses',
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const DeliveryHistoryScreen())),
            ),
            const Divider(height: 1),
            _buildMenuTile(
              context,
              icon: Icons.settings_outlined,
              title: 'Paramètres',
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SettingsScreen())),
            ),
             const Divider(height: 1),
             _buildMenuTile(
              context,
              icon: Icons.help_outline,
              title: 'Aide et Support',
              onTap: () {},
            ),
             const Divider(height: 1),
             _buildMenuTile(
              context,
              icon: Icons.logout,
              title: 'Déconnexion',
              color: Colors.red,
              onTap: () {
                 Navigator.of(context).pushAndRemoveUntil(
                  MaterialPageRoute(builder: (context) => const LoginScreen()),
                  (route) => false,
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuTile(BuildContext context, {required IconData icon, required String title, required VoidCallback onTap, Color? color}) {
    return ListTile(
      leading: Icon(icon, color: color ?? Colors.black54),
      title: Text(title, style: TextStyle(fontWeight: FontWeight.w500, color: color)),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      onTap: onTap,
    );
  }
}