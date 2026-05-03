import 'package:flutter/material.dart';
import '../app_theme.dart';
import '../l10n/app_strings.dart';
import '../models/day.dart';
import '../models/destination.dart';

class DayCard extends StatelessWidget {
  final Day day;
  final Destination destination;
  final VoidCallback onTap;

  const DayCard({
    super.key,
    required this.day,
    required this.destination,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final color = cityColor(destination.city);
    final hasGame = day.activities.any((a) => a.isGameEvent);
    final theme = s.isHe ? (day.themeHe ?? day.theme) : day.theme;
    return InkWell(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          border: Border(left: BorderSide(color: color, width: 4)),
          color: day.isToday
              ? color.withValues(alpha: 0.08)
              : Colors.transparent,
        ),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: color,
              ),
              child: Center(
                child: Text('${day.dayNumber}',
                    style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 14)),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(s.fmtWeekdayShort(day.date),
                      style: const TextStyle(
                          fontSize: 12, color: Color(0xFF757575))),
                  Text(theme,
                      style: const TextStyle(
                          fontSize: 14, fontWeight: FontWeight.w600)),
                ],
              ),
            ),
            if (hasGame)
              const Padding(
                padding: EdgeInsets.only(right: 4),
                child: Text('⚽', style: TextStyle(fontSize: 18)),
              ),
            Icon(Icons.chevron_right, color: color),
          ],
        ),
      ),
    );
  }
}
