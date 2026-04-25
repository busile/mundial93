import 'activity.dart';

class Day {
  final String date;
  final int dayNumber;
  final String theme;
  final List<Activity> activities;

  const Day({
    required this.date,
    required this.dayNumber,
    required this.theme,
    required this.activities,
  });

  bool get isToday => date == DateTime.now().toIso8601String().substring(0, 10);

  List<Activity> get sortedActivities => [...activities]..sort((a, b) => a.sortKey.compareTo(b.sortKey));

  factory Day.fromJson(Map<String, dynamic> j) => Day(
        date: j['date'] as String,
        dayNumber: j['day_number'] as int,
        theme: j['theme'] as String,
        activities: (j['activities'] as List<dynamic>)
            .map((a) => Activity.fromJson(a as Map<String, dynamic>))
            .toList(),
      );
}
