import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'core/theme/app_theme.dart';
import 'core/services/firebase_service.dart';
import 'features/app/presentation/pages/splash_screen.dart';
import 'core/services/service_locator.dart';
import 'features/prayer_times/presentation/providers/prayer_times_provider.dart';
import 'features/quran/presentation/providers/quran_provider.dart';
import 'features/quran/presentation/pages/quran_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await setupServiceLocator();
  // TODO: Set up Firebase configuration before enabling
  // await FirebaseService.initialize();
  runApp(const MeezanApp());
}

class MeezanApp extends StatelessWidget {
  const MeezanApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => getIt<PrayerTimesProvider>(),
        ),
        ChangeNotifierProvider(
          create: (_) {
            final provider = getIt<QuranProvider>();
            // Initialize in the next frame to avoid build phase issues
            Future.microtask(() => provider.initialize());
            return provider;
          },
        ),
      ],
      child: ScreenUtilInit(
        designSize: const Size(375, 812),
        minTextAdapt: true,
        splitScreenMode: true,
        builder: (context, child) {
          return MaterialApp(
          title: 'Meezan',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: ThemeMode.system,
          initialRoute: '/',
          routes: {
            '/': (context) => const SplashScreen(),
            '/quran': (context) => const QuranScreen(),
          },
        );
      },
    ));
  }
}