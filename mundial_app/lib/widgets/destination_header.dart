import 'package:flutter/material.dart';
import '../app_theme.dart';
import '../models/destination.dart';

class DestinationHeader extends StatelessWidget {
  final Destination destination;
  const DestinationHeader(this.destination, {super.key});

  @override
  Widget build(BuildContext context) {
    final color = cityColor(destination.city);
    return Container(
      width: double.infinity,
      color: color,
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(destination.label,
              style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold)),
          const SizedBox(height: 2),
          Text(
            '${_fmt(destination.dateStart)} – ${_fmt(destination.dateEnd)}',
            style:
                TextStyle(color: Colors.white.withValues(alpha: 0.85), fontSize: 13),
          ),
          const SizedBox(height: 2),
          Row(children: [
            Icon(Icons.hotel, color: Colors.white.withValues(alpha: 0.8), size: 13),
            const SizedBox(width: 4),
            Text(destination.hotel.name,
                style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.85), fontSize: 12)),
          ]),
        ],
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
