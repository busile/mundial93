import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../app_theme.dart';
import '../providers/trip_provider.dart';
import '../widgets/activity_tile.dart';

class DayScreen extends ConsumerWidget {
  final String date;
  const DayScreen({super.key, required this.date});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tripAsync = ref.watch(tripProvider);
    return tripAsync.when(
      loading: () => const Scaffold(body: Center(child: CircularProgressIndicator())),
      error: (e, _) => Scaffold(body: Center(child: Text('Error: $e'))),
      data: (trip) {
        final allDays = trip.allDays;
        final day = allDays.firstWhere((d) => d.date == date,
            orElse: () => allDays.first);
        final dest = trip.destinations.firstWhere(
            (d) => d.days.any((dy) => dy.date == date),
            orElse: () => trip.destinations.first);
        final color = cityColor(dest.city);
        final activities = day.sortedActivities;

        return Scaffold(
          body: CustomScrollView(
            slivers: [
              SliverAppBar(
                pinned: true,
                backgroundColor: color,
                foregroundColor: Colors.white,
                title: Text('Day ${day.dayNumber} · ${_fmtDate(day.date)}'),
                expandedHeight: 100,
                flexibleSpace: FlexibleSpaceBar(
                  background: Container(
                    color: color,
                    alignment: Alignment.bottomLeft,
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                    child: Text(day.theme,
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
          ),
        );
      },
    );
  }

  String _fmtDate(String iso) {
    final d = DateTime.parse(iso);
    const months = [
      '', 'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
    ];
    const days = ['', 'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    return '${days[d.weekday]} ${months[d.month]} ${d.day}';
  }
}
