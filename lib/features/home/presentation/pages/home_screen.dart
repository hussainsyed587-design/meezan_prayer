import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';
import '../widgets/prayer_times_card.dart';
import '../widgets/quick_access_grid.dart';
import '../widgets/daily_content_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  String _getIslamicGreeting() {
    final hour = DateTime.now().hour;
    
    if (hour >= 5 && hour < 12) {
      return 'صباح الخير • Good Morning';
    } else if (hour >= 12 && hour < 15) {
      return 'ظهر مبارك • Blessed Noon';
    } else if (hour >= 15 && hour < 18) {
      return 'عصر مبارك • Blessed Afternoon';
    } else if (hour >= 18 && hour < 21) {
      return 'مساء الخير • Good Evening';
    } else {
      return 'ليلة مباركة • Blessed Night';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverAppBar(
              floating: true,
              title: const Text('Meezan'),
              actions: [
                IconButton(
                  icon: const Icon(Icons.settings),
                  onPressed: () {
                    // TODO: Navigate to settings
                  },
                ),
              ],
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _getIslamicGreeting(),
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            color: Theme.of(context).colorScheme.primary,
                            fontWeight: FontWeight.w500,
                          ),
                    ),
                    const SizedBox(height: 24),
                    const PrayerTimesCard(),
                    const SizedBox(height: 24),
                    Text(
                      'Quick Access',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                    const SizedBox(height: 16),
                    const QuickAccessGrid(),
                    const SizedBox(height: 24),
                    const DailyContentCard(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: 0,
        onTap: (index) {
          if (index == 1) { // Quran tab
            Navigator.pushNamed(context, '/quran');
          } else if (index > 1) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('This feature is coming soon!'),
                duration: Duration(seconds: 2),
              ),
            );
          }
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.menu_book),
            label: 'Quran',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.access_time),
            label: 'Prayer',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.explore),
            label: 'Qibla',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.more_horiz),
            label: 'More',
          ),
        ],
      ),
    );
  }
}