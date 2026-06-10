import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';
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
                SectionHeader(s.emergencyContacts),
                _EmergencyContactCard(
                  label: 'Issta Sport (איסתא ספורט)',
                  sublabel: s.travelAgency,
                  phone: '+972533766537',
                  callLabel: s.callNow,
                ),
                const SizedBox(height: 40),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _EmergencyContactCard extends StatelessWidget {
  final String label;
  final String sublabel;
  final String phone;
  final String callLabel;

  const _EmergencyContactCard({
    required this.label,
    required this.sublabel,
    required this.phone,
    required this.callLabel,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          children: [
            const Icon(Icons.phone, size: 20, color: Color(0xFF1A237E)),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(label,
                      style: const TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 15)),
                  const SizedBox(height: 2),
                  Text(sublabel,
                      style: const TextStyle(
                          fontSize: 12, color: Color(0xFF757575))),
                  const SizedBox(height: 2),
                  Text(phone,
                      style: const TextStyle(
                          fontSize: 13, color: Color(0xFF424242))),
                ],
              ),
            ),
            GestureDetector(
              onTap: () => launchUrl(Uri.parse('tel:$phone'),
                  mode: LaunchMode.externalApplication),
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                    color: const Color(0xFF1A237E),
                    borderRadius: BorderRadius.circular(8)),
                child: Text(callLabel,
                    style: const TextStyle(
                        color: Colors.white,
                        fontSize: 13,
                        fontWeight: FontWeight.w600)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
