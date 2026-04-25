import 'day.dart';
import 'hotel.dart';

class Destination {
  final String city;
  final String label;
  final String dateStart;
  final String dateEnd;
  final Hotel hotel;
  final List<Day> days;

  const Destination({
    required this.city,
    required this.label,
    required this.dateStart,
    required this.dateEnd,
    required this.hotel,
    required this.days,
  });

  factory Destination.fromJson(Map<String, dynamic> j) => Destination(
        city: j['city'] as String,
        label: j['label'] as String,
        dateStart: j['date_start'] as String,
        dateEnd: j['date_end'] as String,
        hotel: Hotel.fromJson(j['hotel'] as Map<String, dynamic>),
        days: (j['days'] as List<dynamic>)
            .map((d) => Day.fromJson(d as Map<String, dynamic>))
            .toList(),
      );
}
