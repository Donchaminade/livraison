import 'package:flutter/material.dart';

class DeliveryHistory {
  final String id;
  final String status;
  final Color statusColor;
  final String address;
  final String date;
  final String earnings;

  const DeliveryHistory({
    required this.id,
    required this.status,
    required this.statusColor,
    required this.address,
    required this.date,
    required this.earnings,
  });
}
