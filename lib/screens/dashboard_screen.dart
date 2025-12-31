import 'dart:async';

import 'package:flutter/material.dart';
import 'package:livraison/models/delivery.dart';
import 'package:livraison/screens/available_deliveries_screen.dart';
import 'package:livraison/screens/earnings_screen.dart';
import 'package:livraison/screens/notifications_screen.dart';
import 'package:livraison/widgets/delivery_request_sheet.dart';
import 'navigation_screen.dart';
import 'tracking_screen.dart'; 

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final PageController _pageController = PageController(viewportFraction: 0.9);
  int _currentPage = 0;
  Timer? _timer;
  bool _hasActiveMission = false;

  final List<Delivery> availableDeliveries = const [
    Delivery(id: '#D4567', pickupAddress: 'Restaurant Le Délice', dropoffAddress: '789 Rue de la Paix', distance: 3.2, earnings: 8.50, isRecommended: true, estimatedTime: '15 min'),
    Delivery(id: '#D4568', pickupAddress: 'Supermarché Express', dropoffAddress: '456 Avenue du Port', distance: 5.1, earnings: 11.20, estimatedTime: '20 min'),
    Delivery(id: '#D4569', pickupAddress: 'Pharmacie Centrale', dropoffAddress: '123 Boulevard de la Liberté', distance: 1.8, earnings: 6.00, estimatedTime: '10 min'),
  ];

  @override
  void initState() {
    super.initState();
    _startCarouselTimer();
  }

  void _startCarouselTimer() {
    _timer = Timer.periodic(const Duration(seconds: 5), (Timer timer) {
      if (_currentPage < 2) {
        _currentPage++;
      } else {
        _currentPage = 0;
      }
      if (_pageController.hasClients) {
        _pageController.animateToPage(
        _currentPage,
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeIn,
      );
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _pageController.dispose();
    super.dispose();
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: _buildAppBar(context),
      body: _hasActiveMission ? _buildActiveMissionView() : _buildIdleView(),
    );
  }

  Widget _buildActiveMissionView() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _buildSectionTitle(context, 'Mission Actuelle', button: null),
        const SizedBox(height: 8),
        _buildCurrentMissionCard(context),
      ],
    );
  }

    Widget _buildIdleView() {
    return ListView(
      padding: const EdgeInsets.symmetric(vertical: 16.0),
      children: [
        _buildCarousel(),
        const SizedBox(height: 16),
        _buildStatsGrid(context),
        const SizedBox(height: 16),
          Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: _buildSectionTitle(context, 'Courses Disponibles', button: TextButton(
            onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => const AvailableDeliveriesScreen()));
            },
            child: const Text('Voir tout'),
          )),
        ),
        const SizedBox(height: 8),
        _buildAvailableDeliveries(context),
      ],
    );
  }

  AppBar _buildAppBar(BuildContext context) {
    final theme = Theme.of(context);
    return AppBar(
      backgroundColor: Colors.grey[100],
      elevation: 0,
      title: Text('Tableau de Bord', style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
      actions: [
        const Text('En mission:'),
        Switch(
          value: _hasActiveMission,
          onChanged: (value) {
            setState(() {
              _hasActiveMission = value;
            });
          },
        ),
        IconButton(
          icon: const Icon(Icons.notifications_outlined),
          onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const NotificationsScreen())),
        )
      ],
    );
  }

  // == Re-added widgets for Active Mission View ==
  Widget _buildCurrentMissionCard(BuildContext context) {
    final theme = Theme.of(context);
    return GestureDetector(
       onTap: () {
          Navigator.push(context, MaterialPageRoute(builder: (_) =>  DeliveryDetailsScreen()));
       },
       child: Card(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('#A3521', style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.blue.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text('En Transit', style: theme.textTheme.bodyMedium?.copyWith(color: Colors.blue, fontWeight: FontWeight.bold)),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              _buildInfoRow(theme, Icons.location_on_outlined, '123 Main St, Anytown, USA'),
              const SizedBox(height: 8),
              _buildInfoRow(theme, Icons.timer_outlined, '15 min estimées'),
              const SizedBox(height: 20),
              ElevatedButton.icon(
                onPressed: () {
                   Navigator.push(context, MaterialPageRoute(builder: (_) => const NavigationScreen()));
                },
                icon: const Icon(Icons.navigation_outlined),
                label: const Text('Naviguer'),
                style: theme.elevatedButtonTheme.style?.copyWith(
                   minimumSize: const MaterialStatePropertyAll(Size(double.infinity, 50)),
                )
              ),
            ],
          ),
        ),
      ),
    );
  }

    Widget _buildInfoRow(ThemeData theme, IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, color: Colors.black54, size: 20),
        const SizedBox(width: 8),
        Expanded(child: Text(text, style: theme.textTheme.bodyLarge)),
      ],
    );
  }

  // == Widgets for Idle View ==
  Widget _buildCarousel() {
    return SizedBox(
      height: 150,
      child: PageView(
        controller: _pageController,
        onPageChanged: (int page) {
          setState(() {
            _currentPage = page;
          });
        },
        children: [
          _buildCarouselCard(title: 'Gagnez plus pendant les heures de pointe !', subtitle: 'Des bonus sont actifs de 18h à 21h.', color: Colors.deepOrange),
          _buildCarouselCard(title: 'Nouveau badge de Champion débloqué !', subtitle: 'Merci pour vos 1000 livraisons réussies.', color: Colors.blue),
          _buildCarouselCard(title: 'Conseil du jour', subtitle: 'Un sourire et un mot gentil améliorent votre note.', color: Colors.teal),
        ],
      ),
    );
  }

  Widget _buildCarouselCard({required String title, required String subtitle, required Color color}) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Text(subtitle, style: const TextStyle(color: Colors.white70, fontSize: 14)),
        ],
      ),
    );
  }

  Widget _buildStatsGrid(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: GridView.count(
        crossAxisCount: 2,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 1.8,
        children: [
           _buildStatCard(context, title: 'Gains du Jour', value: '45.70€', icon: Icons.euro, color: Colors.green, onTap: () {
             Navigator.push(context, MaterialPageRoute(builder: (_) => const EarningsScreen()));
           }),
          _buildStatCard(context, title: 'Courses', value: '5', icon: Icons.local_shipping, color: Colors.blue),
          _buildStatCard(context, title: 'Note', value: '4.9 ★', icon: Icons.star, color: Colors.orange),
          _buildStatCard(context, title: 'Acceptation', value: '92%', icon: Icons.check_circle, color: Colors.purple),
        ],
      ),
    );
  }

    Widget _buildStatCard(BuildContext context, {required String title, required String value, required IconData icon, required Color color, VoidCallback? onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        elevation: 0.5,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(title, style: TextStyle(color: Colors.grey[600], fontSize: 13, fontWeight: FontWeight.w500)),
                   Icon(icon, color: color, size: 20),
                ],
              ),
              const Spacer(),
              Text(value, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAvailableDeliveries(BuildContext context) {
    return SizedBox(
      height: 150,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
         padding: const EdgeInsets.only(left: 16),
        itemCount: availableDeliveries.length,
        itemBuilder: (context, index) {
          final delivery = availableDeliveries[index];
          return _buildDeliveryCard(context, delivery);
        },
      ),
    );
  }

  Widget _buildDeliveryCard(BuildContext context, Delivery delivery) {
    final theme = Theme.of(context);
    return SizedBox(
      width: 280,
      child: Card(
        margin: const EdgeInsets.only(right: 12),
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                   Text('${delivery.distance} km', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
                   const Spacer(),
                   Text('${delivery.earnings.toStringAsFixed(2)} €', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold, color: Colors.green[700])),
                ],
              ),
              const Divider(height: 16),
               Expanded(
                 child: Text(
                  'De: ${delivery.pickupAddress}\nÀ: ${delivery.dropoffAddress}',
                  style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
                  overflow: TextOverflow.ellipsis,
                  maxLines: 2,
              ),
               ),
              const SizedBox(height: 8),
              ElevatedButton(
                onPressed: () => _showDeliveryRequest(context),
                style: theme.elevatedButtonTheme.style?.copyWith(
                  minimumSize: const MaterialStatePropertyAll(Size(double.infinity, 35)),
                  textStyle: const MaterialStatePropertyAll(TextStyle(fontSize: 14, fontWeight: FontWeight.bold))
                ),
                child: const Text('Accepter'),
              )
            ],
          ),
        ),
      ),
    );
  }
  
  Widget _buildSectionTitle(BuildContext context, String title, {Widget? button}) {
     return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          title,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold, color: Colors.black54),
        ),
        if (button != null) button,
      ],
    );
  }
}