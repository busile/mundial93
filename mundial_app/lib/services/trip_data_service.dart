import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/trip.dart';

class TripDataService {
  Future<Trip> loadTrip() async {
    final raw = await rootBundle.loadString('assets/data/trip.json');
    final json = jsonDecode(raw) as Map<String, dynamic>;
    return Trip.fromJson(json);
  }
}
