class Activity {
  final String name;
  final String? nameHe;
  final String? time;
  final String? timeWindow;
  final int? durationMin;
  final String location;
  final double? distanceKm;
  final int? driveMin;
  final String description;
  final String? descriptionHe;
  final bool optional;
  final String? accessibilityNotes;
  final String? accessibilityNotesHe;
  final bool bookingRequired;
  final String? bookingStatus;
  final bool isGameEvent;
  final String? mapsUrl;
  final String? wazeUrl;
  final String? videoUrl;

  const Activity({
    required this.name,
    this.nameHe,
    this.time,
    this.timeWindow,
    this.durationMin,
    required this.location,
    this.distanceKm,
    this.driveMin,
    required this.description,
    this.descriptionHe,
    required this.optional,
    this.accessibilityNotes,
    this.accessibilityNotesHe,
    required this.bookingRequired,
    this.bookingStatus,
    required this.isGameEvent,
    this.mapsUrl,
    this.wazeUrl,
    this.videoUrl,
  });

  factory Activity.fromJson(Map<String, dynamic> j) => Activity(
        name: j['name'] as String,
        nameHe: j['name_he'] as String?,
        time: j['time'] as String?,
        timeWindow: j['time_window'] as String?,
        durationMin: j['duration_min'] as int?,
        location: j['location'] as String,
        distanceKm: (j['distance_km'] as num?)?.toDouble(),
        driveMin: j['drive_min'] as int?,
        description: j['description'] as String,
        descriptionHe: j['description_he'] as String?,
        optional: j['optional'] as bool? ?? false,
        accessibilityNotes: j['accessibility_notes'] as String?,
        accessibilityNotesHe: j['accessibility_notes_he'] as String?,
        bookingRequired: j['booking_required'] as bool? ?? false,
        bookingStatus: j['booking_status'] as String?,
        isGameEvent: j['is_game_event'] as bool? ?? false,
        mapsUrl: j['maps_url'] as String?,
        wazeUrl: j['waze_url'] as String?,
        videoUrl: j['video_url'] as String?,
      );

  int get sortKey {
    if (time != null && time != 'TBC') {
      final t = time!.toLowerCase().replaceAll(' ', '');
      final isPm = t.contains('pm');
      final digits = t.replaceAll(RegExp(r'[^0-9:]'), '');
      final parts = digits.split(':');
      int hour = int.tryParse(parts[0]) ?? 12;
      final int minute = parts.length > 1 ? (int.tryParse(parts[1]) ?? 0) : 0;
      if (isPm && hour != 12) hour += 12;
      if (!isPm && hour == 12) hour = 0;
      return hour * 60 + minute;
    }
    const windows = {
      'early morning': 5 * 60,
      'morning':       8 * 60,
      'late morning':  10 * 60,
      'midday':        12 * 60,
      'afternoon':     13 * 60,
      'late afternoon':16 * 60,
      'early evening': 17 * 60,
      'evening':       19 * 60,
      'night':         21 * 60,
    };
    return windows[timeWindow?.toLowerCase()] ?? 99 * 60;
  }
}
