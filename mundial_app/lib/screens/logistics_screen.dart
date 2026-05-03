import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../l10n/app_strings.dart';
import '../providers/trip_provider.dart';
import '../widgets/car_card.dart';
import '../widgets/flight_card.dart';
import '../widgets/hotel_card.dart';
import '../widgets/section_header.dart';

class LogisticsScreen extends ConsumerWidget {
  const LogisticsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tripAsync = ref.watch(tripProvider);
    final s = S.of(context);
    return tripAsync.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, _) => Center(child: Text('Error: $e')),
      data: (trip) => CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SectionHeader(s.flights),
                ...trip.flights.map(FlightCard.new),
                SectionHeader(s.hotels),
                ...trip.destinations.map((d) =>
                    HotelCard(hotel: d.hotel, city: d.city)),
                SectionHeader(s.carRentals),
                ...trip.cars.map(CarCard.new),
                const SizedBox(height: 40),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
