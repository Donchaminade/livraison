import 'dart:async';
import 'package:flutter/material.dart';

class DeliveryRequestSheet extends StatefulWidget {
  const DeliveryRequestSheet({super.key});

  @override
  State<DeliveryRequestSheet> createState() => _DeliveryRequestSheetState();
}

class _DeliveryRequestSheetState extends State<DeliveryRequestSheet> {
  static const int _countdownSeconds = 30;
  int _currentSeconds = _countdownSeconds;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_currentSeconds > 0) {
        setState(() {
          _currentSeconds--;
        });
      } else {
        timer.cancel();
        if (mounted) {
          Navigator.of(context).pop(); // Auto-dismiss sheet when timer ends
        }
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;
    double progress = _currentSeconds / _countdownSeconds;

    return Container(
      padding: const EdgeInsets.all(16.0),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildHeader(textTheme, progress),
          const SizedBox(height: 16),
          _buildMapPlaceholder(),
          const SizedBox(height: 16),
          _buildInfoRow(theme, icon: Icons.store_mall_directory_outlined, title: 'Récupération', subtitle: '123 Pizza Palace, Anytown', time: '5 min'),
          const Divider(height: 24),
          _buildInfoRow(theme, icon: Icons.person_pin_circle_outlined, title: 'Destination', subtitle: '456 Oak Avenue, Anytown', time: '12 min'),
          const SizedBox(height: 24),
          _buildEarnings(textTheme, theme),
          const SizedBox(height: 24),
          _buildActionButtons(),
        ],
      ),
    );
  }

  Widget _buildHeader(TextTheme textTheme, double progress) {
     return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text('Nouvelle Course', style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
        Stack(
          alignment: Alignment.center,
          children: [
            CircularProgressIndicator(
              value: progress,
              strokeWidth: 5,
              backgroundColor: Colors.grey[200],
              valueColor: AlwaysStoppedAnimation<Color>(progress > 0.3 ? Colors.green : Colors.red),
            ),
            Text(
              '$_currentSeconds',
              style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildMapPlaceholder() {
    return Container(
      height: 150,
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(16),
      ),
      child: const Center(
        child: Icon(Icons.map_outlined, color: Colors.black45, size: 60),
      ),
    );
  }

    Widget _buildInfoRow(ThemeData theme, {required IconData icon, required String title, required String subtitle, required String time}) {
    return Row(
      children: [
        Icon(icon, color: Colors.black54, size: 28),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: theme.textTheme.bodyMedium?.copyWith(color: Colors.black54)),
              Text(subtitle, style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
            ],
          ),
        ),
        const SizedBox(width: 12),
        Text(time, style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold, color: theme.primaryColor)),
      ],
    );
  }

  Widget _buildEarnings(TextTheme textTheme, ThemeData theme) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16),
      decoration: BoxDecoration(
        color: theme.primaryColor.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12)
      ),
      child: Center(
        child: Column(
          children: [
             Text('Gains Estimés', style: textTheme.titleMedium),
             const SizedBox(height: 4),
             Text('9.50 €', style: textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold, color: Colors.black87)),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButtons() {
    return Row(
      children: [
        Expanded(
          child: OutlinedButton(
            onPressed: () => Navigator.of(context).pop(),
            style: OutlinedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 16),
              foregroundColor: Colors.red,
              side: const BorderSide(color: Colors.red),
            ),
            child: const Text('Rejeter', style: TextStyle(fontSize: 16)),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          flex: 2,
          child: ElevatedButton.icon(
            onPressed: () {
              // TODO: Navigate to tracking screen with the new delivery details
              Navigator.of(context).pop();
            },
            icon: const Icon(Icons.check),
            label: const Text('Accepter la Course'),
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 16),
              backgroundColor: Colors.green,
              foregroundColor: Colors.white,
            ),
          ),
        ),
      ],
    );
  }
}
