import 'package:flutter/material.dart';

class LangScope extends InheritedWidget {
  final bool isHe;
  const LangScope({super.key, required this.isHe, required super.child});

  static bool isHebrew(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<LangScope>()?.isHe ?? false;

  @override
  bool updateShouldNotify(LangScope old) => isHe != old.isHe;
}

class S {
  final bool _he;
  S._(this._he);
  factory S.fromBool(bool isHe) => S._(isHe);
  static S of(BuildContext context) => S._(LangScope.isHebrew(context));

  bool get isHe => _he;

  String _t(String en, String he) => _he ? he : en;

  String get appTitle => _t(
        'Mundial 93 - Mattan Lebenthal\'s Official Bar-Mitzvah App',
        'מונדיאל 93 - האפליקציה הרשמית של הבר-מצווה של מתן לבנטל',
      );

  String get itinerary => _t('Itinerary', 'מסלול');
  String get logistics => _t('Logistics', 'לוגיסטיקה');
  String get flights => _t('Flights', 'טיסות');
  String get hotels => _t('Hotels', 'מלונות');
  String get carRentals => _t('Car Rentals', 'השכרת רכב');
  String get emergencyContacts => _t('Emergency Contacts', 'אנשי קשר לחירום');
  String get travelAgency => _t('Travel Agency', 'סוכנות נסיעות');
  String get callNow => _t('Call', 'חייג');
  String get website => _t('Website', 'אתר');
  String get waze => 'Waze';
  String get map => _t('Map', 'מפה');
  String get video => _t('Video', 'סרטון');
  String get booked => _t('Booked ✓', 'הוזמן ✓');
  String get bookInAdvance => _t('Book in advance', 'יש להזמין מראש');
  String get pickup => _t('Pickup', 'איסוף');
  String get dropoff => _t('Drop-off', 'החזרה');
  String get rentalCar => _t('Rental Car', 'רכב שכור');
  String get optional => _t('Optional', 'אופציונלי');

  String arrives(String time) => _he ? 'מגיע: $time' : 'Arrives: $time';
  String today(int day) => _he ? 'היום — יום $day מתוך 11' : 'TODAY — Day $day of 11';
  String driveMin(int min) => _he ? '~$min דקות נסיעה' : '~$min min drive';
  String dayHeader(int dayNum, String dateIso) =>
      _he ? 'יום $dayNum · ${_dayScreenDate(dateIso)}' : 'Day $dayNum · ${_dayScreenDate(dateIso)}';

  String translateTimeWindow(String? tw) {
    if (tw == null) return '';
    if (!_he) return tw.isEmpty ? '' : tw[0].toUpperCase() + tw.substring(1);
    const map = {
      'early morning': 'בוקר מוקדם',
      'morning': 'בוקר',
      'late morning': 'סוף בוקר',
      'midday': 'צהריים',
      'afternoon': 'אחה"צ',
      'late afternoon': 'אחר הצהריים',
      'early evening': 'ערב מוקדם',
      'evening': 'ערב',
      'night': 'לילה',
    };
    return map[tw.toLowerCase()] ?? tw;
  }

  // "Jul 1" / "1 יולי"
  String fmtShort(String iso) {
    final d = DateTime.parse(iso);
    return _he
        ? '${d.day} ${_monthsHe[d.month]}'
        : '${_monthsEn[d.month]} ${d.day}';
  }

  // "Mon, Jul 1" / "שני, 1 יולי"
  String fmtWeekdayShort(String iso) {
    final d = DateTime.parse(iso);
    return _he
        ? '${_daysHe[d.weekday]}, ${d.day} ${_monthsHe[d.month]}'
        : '${_daysEn[d.weekday]}, ${_monthsEn[d.month]} ${d.day}';
  }

  // "Mon, 1 Jul 2026" / "שני, 1 יולי 2026"
  String fmtFull(String iso) {
    final d = DateTime.parse(iso);
    return _he
        ? '${_daysHe[d.weekday]}, ${d.day} ${_monthsHe[d.month]} 2026'
        : '${_daysEn[d.weekday]}, ${d.day} ${_monthsEn[d.month]} 2026';
  }

  // Used in DayScreen title: "Mon Jul 1" / "שני 1 יולי"
  String _dayScreenDate(String iso) {
    final d = DateTime.parse(iso);
    return _he
        ? '${_daysHe[d.weekday]} ${d.day} ${_monthsHe[d.month]}'
        : '${_daysEn[d.weekday]} ${_monthsEn[d.month]} ${d.day}';
  }

  static const _monthsEn = [
    '', 'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
    'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
  ];
  static const _monthsHe = [
    '', 'ינואר', 'פברואר', 'מרץ', 'אפריל', 'מאי', 'יוני',
    'יולי', 'אוגוסט', 'ספטמבר', 'אוקטובר', 'נובמבר', 'דצמבר',
  ];
  static const _daysEn = ['', 'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
  static const _daysHe = ['', 'שני', 'שלישי', 'רביעי', 'חמישי', 'שישי', 'שבת', 'ראשון'];
}
