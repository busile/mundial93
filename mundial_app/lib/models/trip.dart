import 'car_rental.dart';
import 'day.dart';
import 'destination.dart';
import 'flight.dart';

class Trip {
  final String name;
  final String startDate;
  final String endDate;
  final List<Destination> destinations;
  final List<Flight> flights;
  final List<CarRental> cars;

  const Trip({
    required this.name,
    required this.startDate,
    required this.endDate,
    required this.destinations,
    required this.flights,
    required this.cars,
  });

  List<Day> get allDays => destinations.expand((d) => d.days).toList();

  Day? get todayDay {
    final today = DateTime.now().toIso8601String().substring(0, 10);
    try {
      return allDays.firstWhere((d) => d.date == today);
    } catch (_) {
      return null;
    }
  }

  factory Trip.fromJson(Map<String, dynamic> j) => Trip(
        name: j['name'] as String,
        startDate: j['start_date'] as String,
        endDate: j['end_date'] as String,
        destinations: (j['destinations'] as List<dynamic>)
            .map((d) => Destination.fromJson(d as Map<String, dynamic>))
            .toList(),
        flights: (j['flights'] as List<dynamic>)
            .map((f) => Flight.fromJson(f as Map<String, dynamic>))
            .toList(),
        cars: (j['cars'] as List<dynamic>)
            .map((c) => CarRental.fromJson(c as Map<String, dynamic>))
            .toList(),
      );
}
