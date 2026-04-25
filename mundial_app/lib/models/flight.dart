class Flight {
  final String airline;
  final String flightNumber;
  final String origin;
  final String destination;
  final String originLabel;
  final String destinationLabel;
  final String date;
  final String? departureTime;
  final String? arrivalTime;
  final String? notes;
  final String? bookingStatus;

  const Flight({
    required this.airline,
    required this.flightNumber,
    required this.origin,
    required this.destination,
    required this.originLabel,
    required this.destinationLabel,
    required this.date,
    this.departureTime,
    this.arrivalTime,
    this.notes,
    this.bookingStatus,
  });

  factory Flight.fromJson(Map<String, dynamic> j) => Flight(
        airline: j['airline'] as String,
        flightNumber: j['flight_number'] as String,
        origin: j['origin'] as String,
        destination: j['destination'] as String,
        originLabel: j['origin_label'] as String,
        destinationLabel: j['destination_label'] as String,
        date: j['date'] as String,
        departureTime: j['departure_time'] as String?,
        arrivalTime: j['arrival_time'] as String?,
        notes: j['notes'] as String?,
        bookingStatus: j['booking_status'] as String?,
      );
}
