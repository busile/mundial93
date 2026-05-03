import 'package:flutter/material.dart';
import '../l10n/app_strings.dart';

class TodayBanner extends StatelessWidget {
  final int dayNumber;
  const TodayBanner(this.dayNumber, {super.key});

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    return Container(
      width: double.infinity,
      color: const Color(0xFF1A237E),
      padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 16),
      child: Row(
        children: [
          const Icon(Icons.today, color: Colors.white, size: 16),
          const SizedBox(width: 8),
          Text(
            s.today(dayNumber),
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 13,
              letterSpacing: 0.5,
            ),
          ),
        ],
      ),
    );
  }
}
