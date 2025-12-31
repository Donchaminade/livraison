import 'package:flutter/material.dart';

class EarningsScreen extends StatelessWidget {
  const EarningsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text('Mes Gains'),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          _buildTodaySummaryCard(theme),
          const SizedBox(height: 24),
          _buildSectionTitle(theme, 'Résumé de la Semaine'),
          const SizedBox(height: 12),
          _buildWeeklyChartCard(),
          const SizedBox(height: 24),
          _buildSectionTitle(theme, 'Transactions Récentes'),
          const SizedBox(height: 12),
          _buildTransactionList(),
        ],
      ),
    );
  }

  Widget _buildTodaySummaryCard(ThemeData theme) {
    return Card(
      color: theme.primaryColor.withOpacity(0.9),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Text(
              'GAINS DU JOUR',
              style: TextStyle(color: Colors.black54, fontWeight: FontWeight.bold, fontSize: 14),
            ),
            const SizedBox(height: 8),
            const Text(
              '45.70 €',
              style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 40),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildStat(title: 'Courses', value: '5'),
                _buildStat(title: 'En ligne', value: '3h 45m'),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStat({required String title, required String value}) {
    return Column(
      children: [
        Text(title, style: const TextStyle(color: Colors.black54, fontSize: 14)),
        const SizedBox(height: 4),
        Text(value, style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 18)),
      ],
    );
  }

  Widget _buildSectionTitle(ThemeData theme, String title) {
    return Text(
      title,
      style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold, color: Colors.black54),
    );
  }

  Widget _buildWeeklyChartCard() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
             AspectRatio(
              aspectRatio: 16/9,
              child: Container(
                color: Colors.grey[200],
                child: const Center(child: Text('Placeholder de Graphique')),
              ),
            ),
            const SizedBox(height: 8),
            const Text('Gains de la semaine : 215.30 €'),
          ],
        ),
      ),
    );
  }

  Widget _buildTransactionList() {
    return Card(
      child: Column(
        children: [
          _buildTransactionRow(isCredit: true, title: 'Course #D4571', amount: '+ 9.00 €', date: 'Aujourd\'hui'),
          const Divider(height: 1),
          _buildTransactionRow(isCredit: true, title: 'Course #D4570', amount: '+ 15.00 €', date: 'Aujourd\'hui'),
           const Divider(height: 1),
          _buildTransactionRow(isCredit: false, title: 'Retrait Portefeuille', amount: '- 50.00 €', date: 'Hier'),
           const Divider(height: 1),
           _buildTransactionRow(isCredit: true, title: 'Course #C5678', amount: '+ 4.80 €', date: 'Hier'),
        ],
      ),
    );
  }

  Widget _buildTransactionRow({required bool isCredit, required String title, required String amount, required String date}) {
    final color = isCredit ? Colors.green[700] : Colors.red[700];
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
      child: Row(
        children: [
          Icon(isCredit ? Icons.arrow_downward : Icons.arrow_upward, color: color, size: 20),
          const SizedBox(width: 12),
          Expanded(child: Text(title, style: const TextStyle(fontWeight: FontWeight.w500))),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(amount, style: TextStyle(fontWeight: FontWeight.bold, color: color)),
              const SizedBox(height: 2),
              Text(date, style: const TextStyle(color: Colors.black45, fontSize: 12)),
            ],
          ),
        ],
      ),
    );
  }
}
