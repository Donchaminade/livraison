import 'package:flutter/material.dart';
import 'package:livraison/widgets/slide_to_confirm.dart';
import 'package:livraison/screens/chat_screen.dart';
import 'package:livraison/screens/proof_delivery_screen.dart';

class DeliveryDetailsScreen extends StatelessWidget {
  const DeliveryDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: const Color(0xFF0F172A),
      appBar: AppBar(
        title: const Text('Détails de la livraison'),
        backgroundColor: const Color(0xFF020617),
        elevation: 0,
      ),
      body: Column(
        children: [
          _buildMapPlaceholder(),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildStatusBlock(theme),
                  const SizedBox(height: 24),
                  _buildClientBlock(context, theme),
                  const Spacer(),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: _buildBottomBar(context),
    );
  }

  // ---------------- MAP ----------------
  Widget _buildMapPlaceholder() {
    return Container(
      height: 280,
      color: Colors.black26,
      child: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.map_outlined, color: Colors.white54, size: 72),
            SizedBox(height: 12),
            Text('Carte Google Maps', style: TextStyle(color: Colors.white54)),
          ],
        ),
      ),
    );
  }

  // ---------------- STATUS ----------------
  Widget _buildStatusBlock(ThemeData theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Statut : En transit',
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 12),
        const LinearProgressIndicator(
          value: 0.6,
          backgroundColor: Colors.white24,
          valueColor: AlwaysStoppedAnimation<Color>(Colors.green),
          minHeight: 8,
        ),
      ],
    );
  }

  // ---------------- CLIENT ----------------
  Widget _buildClientBlock(BuildContext context, ThemeData theme) {
    return Card(
      color: const Color(0xFF020617),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'John Doe',
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              '456 Oak Avenue, Anytown',
              style: TextStyle(color: Colors.white54),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                OutlinedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.call, color: Colors.green),
                  label: const Text('Appeler',
                      style: TextStyle(color: Colors.green)),
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: Colors.green),
                  ),
                ),
                const SizedBox(width: 12),
                ElevatedButton.icon(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => ChatScreen()),
                    );
                  },
                  icon: const Icon(Icons.message),
                  label: const Text('Message'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // ---------------- BOTTOM BAR ----------------
  Widget _buildBottomBar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      child: SlideToConfirmWidget(
        onConfirm: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const ProofDeliveryScreen()),
          );
        },
      ),
    );
  }
}
