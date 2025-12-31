
import 'package:flutter/material.dart';
import 'tracking_screen.dart';

class DeliveryListScreen extends StatelessWidget {
  const DeliveryListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("My Deliveries")),
      body: ListView(
        children: [
          ListTile(
            title: const Text("Order #A3521"),
            subtitle: const Text("In Transit"),
            trailing: ElevatedButton(
              child: const Text("Track"),
              onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) =>  DeliveryDetailsScreen())),
            ),
          )
        ],
      ),
    );
  }
}
