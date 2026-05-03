import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../app_theme.dart';
import '../l10n/app_strings.dart';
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
        final day = allDays.firstWhere((d) => d.date == date,
            orElse: () => allDays.first);
        final dest = trip.destinations.firstWhere(
            (d) => d.days.any((dy) => dy.date == date),
            orElse: () => trip.destinations.first);
        final color = cityColor(dest.city);
        final activities = day.sortedActivities;
        final theme = s.isHe ? (day.themeHe ?? day.theme) : day.theme;

        return CustomScrollView(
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
                  return const SizedBox(height: 40);
                },
                childCount: activities.length + 1,
              ),
            ),
          ],
        );
      },
    );
  }
}
