import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../providers/prayer_times_provider.dart';

class PrayerScreen extends StatelessWidget {
  const PrayerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Prayer Times'),
        actions: [
          IconButton(
            icon: const Icon(Icons.calendar_today),
            onPressed: () {
              // TODO: Show calendar view
            },
          ),
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              // TODO: Show prayer settings
            },
          ),
        ],
      ),
      body: Consumer<PrayerTimesProvider>(
        builder: (context, provider, _) {
          if (provider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (provider.error != null) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(provider.error!),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () {
                      // TODO: Retry loading prayer times
                    },
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          }

          final prayerTimes = provider.prayerTimes;

          return Column(
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
                child: Row(
                  children: [
                    Icon(
                      Icons.location_on,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                    const SizedBox(width: 8),
                    const Expanded(
                      child: Text(
                        'Current Location', // TODO: Show actual location
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                    Text(DateFormat('EEEE, MMMM d').format(DateTime.now())),
                  ],
                ),
              ),
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: prayerTimes.length,
                  itemBuilder: (context, index) {
                    final prayer = prayerTimes[index];
                    return Card(
                      child: ListTile(
                        leading: Icon(
                          Icons.access_time,
                          color: prayer.isNext
                              ? Theme.of(context).colorScheme.primary
                              : null,
                        ),
                        title: Text(
                          prayer.name,
                          style: TextStyle(
                            fontWeight:
                                prayer.isNext ? FontWeight.bold : FontWeight.normal,
                            color: prayer.isNext
                                ? Theme.of(context).colorScheme.primary
                                : null,
                          ),
                        ),
                        trailing: Text(
                          DateFormat('hh:mm a').format(prayer.time),
                          style: TextStyle(
                            fontWeight:
                                prayer.isNext ? FontWeight.bold : FontWeight.normal,
                            color: prayer.isNext
                                ? Theme.of(context).colorScheme.primary
                                : null,
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}