class Delivery {
  final String id;
  final String pickupAddress;
  final String dropoffAddress;
  final double distance;
  final double earnings;
  final bool isRecommended;
  final String estimatedTime;

  const Delivery({
    required this.id,
    required this.pickupAddress,
    required this.dropoffAddress,
    required this.distance,
    required this.earnings,
    this.isRecommended = false,
    required this.estimatedTime,
  });
}
