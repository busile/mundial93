import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/trip.dart';
import '../services/trip_data_service.dart';

final tripProvider = FutureProvider<Trip>((ref) => TripDataService().loadTrip());
