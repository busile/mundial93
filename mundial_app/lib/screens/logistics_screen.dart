import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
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
    return tripAsync.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, _) => Center(child: Text('Error: $e')),
      data: (trip) => CustomScrollView(
        slivers: [
          const SliverAppBar(
            pinned: true,
            title: Text('Logistics'),
            centerTitle: false,
          ),
          SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SectionHeader('Flights'),
                ...trip.flights.map(FlightCard.new),
                const SectionHeader('Hotels'),
                ...trip.destinations.map((d) =>
                    HotelCard(hotel: d.hotel, city: d.city)),
                const SectionHeader('Car Rentals'),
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
