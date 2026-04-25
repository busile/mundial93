import 'package:flutter/material.dart';

class TimeBadge extends StatelessWidget {
  final String? time;
  final String? timeWindow;
  const TimeBadge({super.key, this.time, this.timeWindow});

  @override
  Widget build(BuildContext context) {
    final label = time != null && time != 'TBC'
        ? time!
        : timeWindow != null
            ? _capitalize(timeWindow!)
            : null;
    final isExact = time != null && time != 'TBC';

    if (label == null) return const SizedBox(width: 70);

    return Container(
      width: 70,
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
      decoration: BoxDecoration(
        color: isExact
            ? const Color(0xFF1565C0).withValues(alpha: 0.12)
            : const Color(0xFF546E7A).withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isExact
              ? const Color(0xFF1565C0).withValues(alpha: 0.4)
              : const Color(0xFF546E7A).withValues(alpha: 0.3),
        ),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w600,
          color: isExact ? const Color(0xFF1565C0) : const Color(0xFF546E7A),
        ),
        textAlign: TextAlign.center,
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
      ),
    );
  }

  String _capitalize(String s) =>
      s.isEmpty ? s : s[0].toUpperCase() + s.substring(1);
}
