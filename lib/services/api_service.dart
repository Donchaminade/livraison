import 'package:flutter/material.dart';
import 'package:livraison/models/delivery_history.dart'; // We'll use the model from here

class ApiService {
  // A singleton pattern could be used here in a real app
  factory ApiService() {
    return _singleton;
  }
  ApiService._internal();
  static final ApiService _singleton = ApiService._internal();

  final List<DeliveryHistory> _dummyHistory = const [
     DeliveryHistory(id: '#A3520', status: 'Terminée', statusColor: Colors.green, address: '789 Pine St, Anytown', date: 'Aujourd\'hui, 14:32', earnings: '+ 5.50 €'),
     DeliveryHistory(id: '#A3519', status: 'Annulée', statusColor: Colors.red, address: '101 Maple Ave, Anytown', date: 'Aujourd\'hui, 11:15', earnings: '+ 0.00 €'),
     DeliveryHistory(id: '#B1234', status: 'Terminée', statusColor: Colors.green, address: '234 Elm St, Othertown', date: 'Hier, 18:05', earnings: '+ 7.20 €'),
     DeliveryHistory(id: '#C5678', status: 'Terminée', statusColor: Colors.green, address: '567 Oak Blvd, Anytown', date: 'Hier, 09:45', earnings: '+ 4.80 €'),
     DeliveryHistory(id: '#C5679', status: 'Terminée', statusColor: Colors.green, address: '888 Birch Rd, Othertown', date: 'Hier, 08:30', earnings: '+ 12.10 €'),
  ];
  
  /// Simulates fetching the delivery history from a remote server.
  Future<List<DeliveryHistory>> getDeliveryHistory() async {
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 1));
    
    // In a real app, you might get an error. We can simulate that too.
    // if (Random().nextBool()) {
    //   throw Exception('Failed to load history');
    // }

    return List.from(_dummyHistory);
  }
}
