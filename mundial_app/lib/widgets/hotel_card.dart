import 'package:flutter/material.dart';
import '../app_theme.dart';
import '../models/hotel.dart';

class HotelCard extends StatelessWidget {
  final Hotel hotel;
  final String city;
  const HotelCard({super.key, required this.hotel, required this.city});

  @override
  Widget build(BuildContext context) {
    final color = cityColor(city);
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: Container(
        decoration: BoxDecoration(
          border: Border(left: BorderSide(color: color, width: 4)),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(Icons.hotel, color: color, size: 22),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(city,
                        style: TextStyle(
                            fontSize: 11,
                            color: color,
                            fontWeight: FontWeight.w600)),
                    Text(hotel.name,
                        style: const TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 14)),
                    if (hotel.address != null)
                      Text(hotel.address!,
                          style: const TextStyle(
                              fontSize: 12, color: Color(0xFF757575))),
                    const SizedBox(height: 4),
                    Text(
                        '${_fmt(hotel.checkIn)} → ${_fmt(hotel.checkOut)}',
                        style: const TextStyle(
                            fontSize: 12, color: Color(0xFF424242))),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _fmt(String iso) {
    final d = DateTime.parse(iso);
    const months = [
      '', 'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
    ];
    return '${months[d.month]} ${d.day}';
  }
}
