import 'package:flutter/material.dart';
import '../models/car_rental.dart';

class CarCard extends StatelessWidget {
  final CarRental car;
  const CarCard(this.car, {super.key});

  @override
  Widget build(BuildContext context) => Card(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(children: [
                const Icon(Icons.directions_car,
                    size: 18, color: Color(0xFF1A237E)),
                const SizedBox(width: 8),
                Text(car.vehicleType ?? 'Rental Car',
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 15)),
                if (car.costUsd != null) ...[
                  const Spacer(),
                  Text('\$${car.costUsd}',
                      style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF424242))),
                ],
              ]),
              const SizedBox(height: 10),
              _leg(Icons.flight_land, 'Pickup',
                  car.pickupLocation, car.pickupDate, car.pickupTime),
              const Padding(
                padding: EdgeInsets.only(left: 12, top: 2, bottom: 2),
                child: Icon(Icons.more_vert, size: 16, color: Colors.grey),
              ),
              _leg(Icons.flight_takeoff, 'Drop-off',
                  car.dropoffLocation, car.dropoffDate, car.dropoffTime),
              if (car.notes != null)
                Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Text(car.notes!,
                      style: const TextStyle(
                          fontSize: 12, color: Color(0xFF757575))),
                ),
            ],
          ),
        ),
      );

  Widget _leg(IconData icon, String label, String location, String date,
      String time) =>
      Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Icon(icon, size: 16, color: const Color(0xFF9E9E9E)),
        const SizedBox(width: 8),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(label,
                style: const TextStyle(
                    fontSize: 10,
                    color: Color(0xFF9E9E9E),
                    fontWeight: FontWeight.w600)),
            Text(location,
                style: const TextStyle(fontSize: 13)),
            Text('${_fmt(date)}  ·  $time',
                style: const TextStyle(
                    fontSize: 12, color: Color(0xFF757575))),
          ]),
        ),
      ]);

  String _fmt(String iso) {
    final d = DateTime.parse(iso);
    const months = [
      '', 'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
    ];
    return '${months[d.month]} ${d.day}';
  }
}
