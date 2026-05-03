import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../app_theme.dart';
import '../l10n/app_strings.dart';
import '../models/day.dart';
import '../providers/trip_provider.dart';
import '../widgets/activity_tile.dart';

class DayScreen extends ConsumerWidget {
  final String date;
  const DayScreen({super.key, required this.date});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tripAsync = ref.watch(tripProvider);
    final s = S.of(context);
    return tripAsync.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, _) => Center(child: Text('Error: $e')),
      data: (trip) {
        final allDays = trip.allDays;
        final idx = allDays.indexWhere((d) => d.date == date);
        final day = idx >= 0 ? allDays[idx] : allDays.first;
        final dest = trip.destinations.firstWhere(
            (d) => d.days.any((dy) => dy.date == date),
            orElse: () => trip.destinations.first);
        final color = cityColor(dest.city);
        final activities = day.sortedActivities;
        final theme = s.isHe ? (day.themeHe ?? day.theme) : day.theme;

        final prevDay = idx > 0 ? allDays[idx - 1] : null;
        final nextDay = idx < allDays.length - 1 ? allDays[idx + 1] : null;

        return Stack(
          children: [
            CustomScrollView(
              slivers: [
                SliverAppBar(
                  automaticallyImplyLeading: false,
                  pinned: true,
                  backgroundColor: color,
                  foregroundColor: Colors.white,
                  title: Text(s.dayHeader(day.dayNumber, day.date)),
                  expandedHeight: 80,
                  flexibleSpace: FlexibleSpaceBar(
                    background: Container(
                      color: color,
                      alignment: s.isHe ? Alignment.bottomRight : Alignment.bottomLeft,
                      padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                      child: Text(theme,
                          style: TextStyle(
                              color: Colors.white.withValues(alpha: 0.9),
                              fontSize: 15)),
                    ),
                  ),
                ),
                SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (ctx, i) {
                      if (i < activities.length) {
                        return Column(children: [
                          ActivityTile(activities[i]),
                          const Divider(height: 1, indent: 98),
                        ]);
                      }
                      return null;
                    },
                    childCount: activities.length,
                  ),
                ),
                const SliverToBoxAdapter(child: SizedBox(height: 72)),
              ],
            ),
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: _DayNavBar(
                prevDay: prevDay,
                nextDay: nextDay,
                color: color,
              ),
            ),
          ],
        );
      },
    );
  }
}

class _DayNavBar extends StatelessWidget {
  final Day? prevDay;
  final Day? nextDay;
  final Color color;
  const _DayNavBar({this.prevDay, this.nextDay, required this.color});

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    return ColoredBox(
      color: Theme.of(context).scaffoldBackgroundColor,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Divider(height: 1),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            child: Row(
              children: [
                Expanded(
                  child: prevDay != null
                      ? _NavButton(
                          icon: Icons.chevron_left,
                          day: prevDay!,
                          isNext: false,
                          color: color,
                          s: s,
                          onTap: () => context.go('/day/${prevDay!.date}'),
                        )
                      : const SizedBox(),
                ),
                Expanded(
                  child: nextDay != null
                      ? _NavButton(
                          icon: Icons.chevron_right,
                          day: nextDay!,
                          isNext: true,
                          color: color,
                          s: s,
                          onTap: () => context.go('/day/${nextDay!.date}'),
                        )
                      : const SizedBox(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _NavButton extends StatelessWidget {
  final IconData icon;
  final Day day;
  final bool isNext;
  final Color color;
  final S s;
  final VoidCallback onTap;
  const _NavButton({
    required this.icon,
    required this.day,
    required this.isNext,
    required this.color,
    required this.s,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final dayLabel = s.isHe ? 'יום ${day.dayNumber}' : 'Day ${day.dayNumber}';
    final dateLabel = s.fmtWeekdayShort(day.date);
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
        child: Row(
          mainAxisAlignment:
              isNext ? MainAxisAlignment.end : MainAxisAlignment.start,
          children: [
            if (!isNext) Icon(icon, color: color, size: 20),
            const SizedBox(width: 4),
            Column(
              crossAxisAlignment:
                  isNext ? CrossAxisAlignment.end : CrossAxisAlignment.start,
              children: [
                Text(dayLabel,
                    style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        color: color)),
                Text(dateLabel,
                    style: const TextStyle(
                        fontSize: 11, color: Color(0xFF757575))),
              ],
            ),
            const SizedBox(width: 4),
            if (isNext) Icon(icon, color: color, size: 20),
          ],
        ),
      ),
    );
  }
}
