class CarRental {
  final String id;
  final String pickupLocation;
  final String pickupDate;
  final String pickupTime;
  final String dropoffLocation;
  final String dropoffDate;
  final String dropoffTime;
  final String? vehicleType;
  final int? costUsd;
  final String? notes;

  const CarRental({
    required this.id,
    required this.pickupLocation,
    required this.pickupDate,
    required this.pickupTime,
    required this.dropoffLocation,
    required this.dropoffDate,
    required this.dropoffTime,
    this.vehicleType,
    this.costUsd,
    this.notes,
  });

  factory CarRental.fromJson(Map<String, dynamic> j) => CarRental(
        id: j['id'] as String,
        pickupLocation: j['pickup_location'] as String,
        pickupDate: j['pickup_date'] as String,
        pickupTime: j['pickup_time'] as String,
        dropoffLocation: j['dropoff_location'] as String,
        dropoffDate: j['dropoff_date'] as String,
        dropoffTime: j['dropoff_time'] as String,
        vehicleType: j['vehicle_type'] as String?,
        costUsd: j['cost_usd'] as int?,
        notes: j['notes'] as String?,
      );
}
