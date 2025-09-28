import 'package:dio/dio.dart';
import '../models/prayer_time.dart';

class PrayerTimesService {
  final Dio _dio;
  final String baseUrl = 'http://api.aladhan.com/v1';

  PrayerTimesService() : _dio = Dio();

  Future<List<PrayerTime>> getPrayerTimes({
    required double latitude,
    required double longitude,
    required String method,
    DateTime? date,
  }) async {
    try {
      final now = date ?? DateTime.now();
      final dateStr = '${now.day}-${now.month}-${now.year}';
      
      final response = await _dio.get(
        '$baseUrl/timings/$dateStr',
        queryParameters: {
          'latitude': latitude,
          'longitude': longitude,
          'method': method,
          'timezone': DateTime.now().timeZoneName,
        },
      );

      if (response.statusCode == 200) {
        final data = response.data;
        final timings = data['data']['timings'];
        
        List<PrayerTime> prayerTimes = [];
        DateTime now = DateTime.now();
        DateTime? nextPrayer;

        for (String name in PrayerTime.prayerNames) {
          if (timings[name] != null) {
            final timeStr = timings[name];
            final parts = timeStr.split(':');
            final hour = int.parse(parts[0]);
            final minute = int.parse(parts[1]);

            final time = DateTime(
              now.year,
              now.month,
              now.day,
              hour,
              minute,
            );

            if (time.isAfter(now) && nextPrayer == null) {
              nextPrayer = time;
            }

            prayerTimes.add(PrayerTime(
              name: name,
              time: time,
              isNext: nextPrayer == time,
            ));
          }
        }

        return prayerTimes;
      }
      throw Exception('Failed to load prayer times');
    } catch (e) {
      throw Exception('Error fetching prayer times: $e');
    }
  }
}