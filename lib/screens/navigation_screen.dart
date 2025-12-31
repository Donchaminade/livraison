import 'package:flutter/material.dart';

class NavigationScreen extends StatelessWidget {
  const NavigationScreen({super.key});

  void _showReportObstacleSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        final theme = Theme.of(context);
        return Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Signaler un Obstacle',
                textAlign: TextAlign.center,
                style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 24),
              _buildObstacleOption(context, icon: Icons.traffic, color: Colors.orange, label: 'Trafic Dense'),
              const SizedBox(height: 12),
              _buildObstacleOption(context, icon: Icons.construction, color: Colors.brown, label: 'Travaux'),
              const SizedBox(height: 12),
              _buildObstacleOption(context, icon: Icons.cancel, color: Colors.red, label: 'Route Fermée'),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () => Navigator.of(context).pop(),
                style: ElevatedButton.styleFrom(backgroundColor: Colors.grey[300]),
                child: const Text('Annuler'),
              )
            ],
          ),
        );
      },
    );
  }

  Widget _buildObstacleOption(BuildContext context, {required IconData icon, required Color color, required String label}) {
    return OutlinedButton.icon(
      onPressed: () {
        // In a real app, this would send the report
        Navigator.of(context).pop();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('$label signalé. Merci !'),
            backgroundColor: Colors.green,
          ),
        );
      },
      icon: Icon(icon, color: color),
      label: Text(label),
      style: OutlinedButton.styleFrom(
        padding: const EdgeInsets.symmetric(vertical: 16),
        textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          _buildMapPlaceholder(),
          _buildTopBar(context),
          _buildTrafficAlert(context),
          _buildFloatingActions(context),
        ],
      ),
    );
  }

  Widget _buildMapPlaceholder() {
    return Container(
      color: Colors.grey[300],
      child: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.map_outlined, color: Colors.black54, size: 120),
            SizedBox(height: 16),
            Text('Carte en plein écran', style: TextStyle(color: Colors.black54, fontSize: 18)),
          ],
        ),
      ),
    );
  }

  Widget _buildTopBar(BuildContext context) {
    final theme = Theme.of(context);
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            FloatingActionButton(
              onPressed: () => Navigator.of(context).pop(),
              backgroundColor: Colors.white,
              foregroundColor: Colors.black,
              mini: true,
              heroTag: 'back_nav',
              child: const Icon(Icons.arrow_back),
            ),
            const Spacer(),
            Card(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text('3.1 km', style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold, color: theme.primaryColor)),
                    Text('5 min', style: theme.textTheme.bodyMedium?.copyWith(color: Colors.black54)),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTrafficAlert(BuildContext context) {
    return Positioned(
      bottom: 30,
      left: 16,
      right: 16,
      child: Card(
        color: Colors.orange,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            children: [
              const Icon(Icons.warning_amber_rounded, color: Colors.white, size: 32),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Accident Détecté', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold, color: Colors.white)),
                    Text('Ralentissement suggéré.', style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.white.withOpacity(0.9))),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFloatingActions(BuildContext context) {
    final theme = Theme.of(context);
    return Positioned(
      bottom: 120,
      right: 16,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          FloatingActionButton(
            onPressed: () => _showReportObstacleSheet(context),
            heroTag: 'report',
            backgroundColor: Colors.white,
            foregroundColor: Colors.blue,
            child: const Icon(Icons.report_problem_outlined),
          ),
          const SizedBox(height: 12),
          FloatingActionButton(
            onPressed: () {},
            heroTag: 'alt_route',
            backgroundColor: theme.primaryColor,
            foregroundColor: Colors.black,
            child: const Icon(Icons.alt_route_outlined),
          ),
        ],
      ),
    );
  }
}
