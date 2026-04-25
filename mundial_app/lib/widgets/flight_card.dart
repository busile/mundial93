import 'package:flutter/material.dart';
import '../models/flight.dart';

class FlightCard extends StatelessWidget {
  final Flight flight;
  const FlightCard(this.flight, {super.key});

  @override
  Widget build(BuildContext context) => Card(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(children: [
                const Icon(Icons.flight, size: 18, color: Color(0xFF1A237E)),
                const SizedBox(width: 8),
                Text('${flight.airline} ${flight.flightNumber}',
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 15)),
                const Spacer(),
                if (flight.bookingStatus == 'booked')
                  _statusChip('Booked ✓', Colors.green.shade700,
                      Colors.green.shade50),
              ]),
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _airport(flight.origin, flight.originLabel),
                  const Icon(Icons.arrow_forward, color: Color(0xFF9E9E9E)),
                  _airport(flight.destination, flight.destinationLabel,
                      align: CrossAxisAlignment.end),
                ],
              ),
              const SizedBox(height: 8),
              Text(_fmtDate(flight.date),
                  style: const TextStyle(
                      fontSize: 12, color: Color(0xFF757575))),
              if (flight.arrivalTime != null)
                Text('Arrives: ${flight.arrivalTime}',
                    style: const TextStyle(
                        fontSize: 12, color: Color(0xFF757575))),
              if (flight.notes != null)
                Padding(
                  padding: const EdgeInsets.only(top: 6),
                  child: Text(flight.notes!,
                      style: const TextStyle(
                          fontSize: 12, color: Color(0xFF424242))),
                ),
            ],
          ),
        ),
      );

  Widget _airport(String code, String label,
          {CrossAxisAlignment align = CrossAxisAlignment.start}) =>
      Column(
        crossAxisAlignment: align,
        children: [
          Text(code,
              style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1A237E))),
          SizedBox(
            width: 120,
            child: Text(label,
                style:
                    const TextStyle(fontSize: 11, color: Color(0xFF757575)),
                textAlign: align == CrossAxisAlignment.end
                    ? TextAlign.right
                    : TextAlign.left,
                maxLines: 2),
          ),
        ],
      );

  Widget _statusChip(String label, Color text, Color bg) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
        decoration: BoxDecoration(
            color: bg, borderRadius: BorderRadius.circular(12)),
        child: Text(label,
            style: TextStyle(
                fontSize: 11, color: text, fontWeight: FontWeight.w600)),
      );

  String _fmtDate(String iso) {
    final d = DateTime.parse(iso);
    const months = [
      '', 'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
    ];
    const days = ['', 'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    return '${days[d.weekday]}, ${d.day} ${months[d.month]} 2026';
  }
}
