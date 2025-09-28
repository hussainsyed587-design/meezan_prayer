import 'package:flutter/material.dart';
import 'theme_selection_screen.dart';

class NotificationPreferencesScreen extends StatefulWidget {
  const NotificationPreferencesScreen({super.key});

  @override
  State<NotificationPreferencesScreen> createState() =>
      _NotificationPreferencesScreenState();
}

class _NotificationPreferencesScreenState
    extends State<NotificationPreferencesScreen> {
  bool _prayerReminders = true;
  bool _athanNotifications = true;
  bool _suhoorReminders = false;
  bool _iftarReminders = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 48),
              Text(
                'Notification Settings',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
              const SizedBox(height: 16),
              Text(
                'Choose which notifications you\'d like to receive.',
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              const SizedBox(height: 32),
              Card(
                child: Column(
                  children: [
                    SwitchListTile(
                      title: const Text('Prayer Reminders'),
                      subtitle:
                          const Text('Get notified before each prayer time'),
                      value: _prayerReminders,
                      onChanged: (bool value) {
                        setState(() {
                          _prayerReminders = value;
                        });
                      },
                    ),
                    const Divider(),
                    SwitchListTile(
                      title: const Text('Athan Notifications'),
                      subtitle: const Text('Play Athan at prayer times'),
                      value: _athanNotifications,
                      onChanged: (bool value) {
                        setState(() {
                          _athanNotifications = value;
                        });
                      },
                    ),
                    const Divider(),
                    SwitchListTile(
                      title: const Text('Suhoor Reminders'),
                      subtitle:
                          const Text('Get notified before Suhoor time in Ramadan'),
                      value: _suhoorReminders,
                      onChanged: (bool value) {
                        setState(() {
                          _suhoorReminders = value;
                        });
                      },
                    ),
                    const Divider(),
                    SwitchListTile(
                      title: const Text('Iftar Reminders'),
                      subtitle:
                          const Text('Get notified before Iftar time in Ramadan'),
                      value: _iftarReminders,
                      onChanged: (bool value) {
                        setState(() {
                          _iftarReminders = value;
                        });
                      },
                    ),
                  ],
                ),
              ),
              const Spacer(),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 24.0),
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      // Save notification preferences
                      Navigator.of(context).pushReplacement(
                        MaterialPageRoute(
                          builder: (_) => const ThemeSelectionScreen(),
                        ),
                      );
                    },
                    child: const Padding(
                      padding: EdgeInsets.symmetric(vertical: 16.0),
                      child: Text(
                        'Continue',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}