class Hotel {
  final String name;
  final String? address;
  final String checkIn;
  final String checkOut;

  const Hotel({
    required this.name,
    this.address,
    required this.checkIn,
    required this.checkOut,
  });

  factory Hotel.fromJson(Map<String, dynamic> j) => Hotel(
        name: j['name'] as String,
        address: j['address'] as String?,
        checkIn: j['check_in'] as String,
        checkOut: j['check_out'] as String,
      );
}
