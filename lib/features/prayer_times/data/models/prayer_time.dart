class PrayerTime {
  final String name;
  final DateTime time;
  final bool isNext;

  PrayerTime({
    required this.name,
    required this.time,
    this.isNext = false,
  });

  static List<String> get prayerNames => [
        'Fajr',
        'Sunrise',
        'Dhuhr',
        'Asr',
        'Maghrib',
        'Isha',
      ];
}