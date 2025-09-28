import 'package:flutter/foundation.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../features/prayer_times/data/services/prayer_times_service.dart';
import '../../features/prayer_times/presentation/providers/prayer_times_provider.dart';
import '../../features/quran/data/services/quran_service.dart';
import '../../features/quran/presentation/providers/quran_provider.dart';

final getIt = GetIt.instance;

Future<void> setupServiceLocator() async {
  try {
    // Services
    final sharedPreferences = await SharedPreferences.getInstance();
    getIt.registerLazySingleton(() => sharedPreferences);
    getIt.registerLazySingleton(() => PrayerTimesService());
    getIt.registerLazySingleton(() => QuranService());
    
    // Providers
    getIt.registerLazySingleton(() => PrayerTimesProvider(
          prayerTimesService: getIt<PrayerTimesService>(),
          prefs: getIt<SharedPreferences>(),
        ));
    getIt.registerLazySingleton(() => QuranProvider(
          quranService: getIt<QuranService>(),
          prefs: getIt<SharedPreferences>(),
        ));
  } catch (e) {
    debugPrint('Error setting up service locator: $e');
  }
}