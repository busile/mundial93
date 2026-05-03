class Hotel {
  final String name;
  final String? address;
  final String checkIn;
  final String checkOut;
  final String? url;
  final String? mapsUrl;
  final String? wazeUrl;

  const Hotel({
    required this.name,
    this.address,
    required this.checkIn,
    required this.checkOut,
    this.url,
    this.mapsUrl,
    this.wazeUrl,
  });

  factory Hotel.fromJson(Map<String, dynamic> j) => Hotel(
        name: j['name'] as String,
        address: j['address'] as String?,
        checkIn: j['check_in'] as String,
        checkOut: j['check_out'] as String,
        url: j['url'] as String?,
        mapsUrl: j['maps_url'] as String?,
        wazeUrl: j['waze_url'] as String?,
      );
}
