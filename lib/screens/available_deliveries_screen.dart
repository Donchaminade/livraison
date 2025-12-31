import 'package:flutter/material.dart';
import 'package:livraison/models/delivery.dart';
import 'package:livraison/widgets/delivery_request_sheet.dart';

enum SortOption { distance, earnings }

class AvailableDeliveriesScreen extends StatefulWidget {
  const AvailableDeliveriesScreen({super.key});

  @override
  State<AvailableDeliveriesScreen> createState() => _AvailableDeliveriesScreenState();
}

class _AvailableDeliveriesScreenState extends State<AvailableDeliveriesScreen> {
  // Dummy data
  final List<Delivery> _allDeliveries = const [
    Delivery(id: '#D4567', pickupAddress: 'Restaurant Le Délice', dropoffAddress: '789 Rue de la Paix', distance: 3.2, earnings: 8.50, isRecommended: true, estimatedTime: '15 min'),
    Delivery(id: '#D4568', pickupAddress: 'Supermarché Express', dropoffAddress: '456 Avenue du Port', distance: 5.1, earnings: 11.20, estimatedTime: '20 min'),
    Delivery(id: '#D4569', pickupAddress: 'Pharmacie Centrale', dropoffAddress: '123 Boulevard de la Liberté', distance: 1.8, earnings: 6.00, estimatedTime: '10 min'),
    Delivery(id: '#D4570', pickupAddress: 'Magasin Électronique', dropoffAddress: '321 Rue du Commerce', distance: 8.5, earnings: 15.00, isRecommended: true, estimatedTime: '25 min'),
    Delivery(id: '#D4571', pickupAddress: 'Fleuriste Belle-Fleur', dropoffAddress: '654 Chemin des Roses', distance: 4.2, earnings: 9.00, estimatedTime: '18 min'),
  ];
  
  List<Delivery> _availableDeliveries = [];
  SortOption _sortOption = SortOption.distance;

  @override
  void initState() {
    super.initState();
    // Start with a populated list
    _availableDeliveries = List.from(_allDeliveries);
    _sortDeliveries();
  }

  void _sortDeliveries() {
      if (_sortOption == SortOption.distance) {
        _availableDeliveries.sort((a, b) => a.distance.compareTo(b.distance));
      } else if (_sortOption == SortOption.earnings) {
        _availableDeliveries.sort((a, b) => b.earnings.compareTo(a.earnings));
      }
  }

  void _showDeliveryRequest(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      isDismissible: false,
      enableDrag: false,
      backgroundColor: Colors.transparent,
      builder: (context) => const DeliveryRequestSheet(),
    );
  }

  void _onSortChanged(SortOption? newOption) {
    if (newOption != null) {
      setState(() {
        _sortOption = newOption;
        _sortDeliveries();
      });
    }
     Navigator.of(context).pop();
  }

  void _showFilterSheet() {
    showModalBottomSheet(
      context: context,
       shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return StatefulBuilder(
          builder: (BuildContext context, StateSetter modalState) {
            return Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                   Text(
                    'Trier les Courses',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 24),
                  RadioListTile<SortOption>(
                    title: const Text('Trier par distance (la plus courte)'),
                    value: SortOption.distance,
                    groupValue: _sortOption,
                    onChanged: (val) {
                      modalState(() {
                        // We can reflect the change in the modal, but the actual sort happens on pop.
                      });
                       _onSortChanged(val);
                    },
                  ),
                  RadioListTile<SortOption>(
                     title: const Text('Trier par gains (les plus élevés)'),
                    value: SortOption.earnings,
                    groupValue: _sortOption,
                    onChanged: (val) {
                       modalState(() {
                        // We can reflect the change in the modal, but the actual sort happens on pop.
                      });
                      _onSortChanged(val);
                    },
                  ),
                ],
              ),
            );
          }
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text('Courses Disponibles'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.filter_list),
            onPressed: _availableDeliveries.isEmpty ? null : _showFilterSheet,
          ),
        ],
      ),
      body: _availableDeliveries.isEmpty 
          ? _buildEmptyState()
          : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: _availableDeliveries.length,
              itemBuilder: (context, index) {
                final delivery = _availableDeliveries[index];
                return _buildDeliveryCard(context, delivery);
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          setState(() {
            if (_availableDeliveries.isEmpty) {
              _availableDeliveries = List.from(_allDeliveries);
              _sortDeliveries();
            } else {
              _availableDeliveries.clear();
            }
          });
        },
        child: Icon(_availableDeliveries.isEmpty ? Icons.download_for_offline : Icons.clear_all),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.explore_off_outlined, size: 80, color: Colors.grey[400]),
          const SizedBox(height: 16),
          Text(
            'Aucune course disponible',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(color: Colors.grey[600]),
          ),
          const SizedBox(height: 8),
          Text(
            'Veuillez revenir plus tard.',
            style: TextStyle(color: Colors.grey[500]),
          ),
        ],
      ),
    );
  }

  Widget _buildDeliveryCard(BuildContext context, Delivery delivery) {
    final theme = Theme.of(context);
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(delivery.id, style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
                if (delivery.isRecommended)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.deepOrange.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text('Recommandé', style: TextStyle(color: Colors.deepOrange, fontWeight: FontWeight.bold, fontSize: 12)),
                  ),
              ],
            ),
            const Divider(height: 20),
            _buildCardInfoRow(icon: Icons.store_mall_directory_outlined, text: delivery.pickupAddress),
            const SizedBox(height: 8),
            _buildCardInfoRow(icon: Icons.person_pin_circle_outlined, text: delivery.dropoffAddress),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildStat(title: 'Distance', value: '${delivery.distance} km'),
                _buildStat(title: 'Temps Estimé', value: delivery.estimatedTime),
                _buildStat(title: 'Gains', value: '${delivery.earnings.toStringAsFixed(2)} €', highlight: true),
              ],
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => _showDeliveryRequest(context),
              style: theme.elevatedButtonTheme.style?.copyWith(
                minimumSize: const MaterialStatePropertyAll(Size(double.infinity, 45)),
              ),
              child: const Text('Accepter cette Course'),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildCardInfoRow({required IconData icon, required String text}) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: Colors.black45, size: 20),
        const SizedBox(width: 12),
        Expanded(child: Text(text, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500))),
      ],
    );
  }

  Widget _buildStat({required String title, required String value, bool highlight = false}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: const TextStyle(color: Colors.black54, fontSize: 12)),
        const SizedBox(height: 2),
        Text(
          value,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: highlight ? Colors.green[700] : Colors.black,
          ),
        ),
      ],
    );
  }
}
