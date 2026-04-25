import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../models/day.dart';
import '../models/destination.dart';
import '../providers/trip_provider.dart';
import '../widgets/day_card.dart';
import '../widgets/destination_header.dart';
import '../widgets/today_banner.dart';

class ItineraryScreen extends ConsumerWidget {
  const ItineraryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tripAsync = ref.watch(tripProvider);
    return tripAsync.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, _) => Center(child: Text('Error: $e')),
      data: (trip) {
        final todayDate = DateTime.now().toIso8601String().substring(0, 10);

        final items = <_Item>[];
        for (final dest in trip.destinations) {
          items.add(_DestHeader(dest));
          for (final day in dest.days) {
            if (day.date == todayDate) items.add(_TodayItem(day.dayNumber));
            items.add(_DayItem(day, dest));
          }
        }

        return CustomScrollView(
          slivers: [
            const SliverAppBar(
              pinned: true,
              title: Text('Mundial 2026'),
              centerTitle: false,
            ),
            SliverList(
              delegate: SliverChildBuilderDelegate(
                (ctx, i) {
                  final item = items[i];
                  if (item is _DestHeader) {
                    return DestinationHeader(item.dest);
                  } else if (item is _TodayItem) {
                    return TodayBanner(item.dayNumber);
                  } else if (item is _DayItem) {
                    return Column(children: [
                      DayCard(
                        day: item.day,
                        destination: item.dest,
                        onTap: () => context.push('/day/${item.day.date}'),
                      ),
                      const Divider(height: 1, indent: 16),
                    ]);
                  }
                  return const SizedBox.shrink();
                },
                childCount: items.length,
              ),
            ),
            const SliverToBoxAdapter(child: SizedBox(height: 40)),
          ],
        );
      },
    );
  }
}

sealed class _Item {}
class _DestHeader extends _Item { final Destination dest; _DestHeader(this.dest); }
class _TodayItem extends _Item { final int dayNumber; _TodayItem(this.dayNumber); }
class _DayItem extends _Item { final Day day; final Destination dest; _DayItem(this.day, this.dest); }
