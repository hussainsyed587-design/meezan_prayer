import 'package:flutter/material.dart';
import 'notification_preferences_screen.dart';

class MadhabSelectionScreen extends StatefulWidget {
  const MadhabSelectionScreen({super.key});

  @override
  State<MadhabSelectionScreen> createState() => _MadhabSelectionScreenState();
}

class _MadhabSelectionScreenState extends State<MadhabSelectionScreen> {
  String? _selectedMadhab;

  final List<Map<String, String>> _madhabs = [
    {
      'name': 'Hanafi',
      'description': 'Founded by Imam Abu Hanifa',
    },
    {
      'name': 'Shafi\'i',
      'description': 'Founded by Imam Al-Shafi\'i',
    },
    {
      'name': 'Maliki',
      'description': 'Founded by Imam Malik',
    },
    {
      'name': 'Hanbali',
      'description': 'Founded by Imam Ahmad ibn Hanbal',
    },
  ];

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
                'Select Your Madhab',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Choose your preferred calculation method for prayer times.',
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              const SizedBox(height: 32),
              Expanded(
                child: ListView.builder(
                  itemCount: _madhabs.length,
                  itemBuilder: (context, index) {
                    final madhab = _madhabs[index];
                    return Card(
                      margin: const EdgeInsets.only(bottom: 16),
                      child: RadioListTile(
                        title: Text(
                          madhab['name']!,
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        subtitle: Text(madhab['description']!),
                        value: madhab['name'],
                        groupValue: _selectedMadhab,
                        onChanged: (value) {
                          setState(() {
                            _selectedMadhab = value as String;
                          });
                        },
                      ),
                    );
                  },
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 24.0),
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _selectedMadhab != null
                        ? () {
                            Navigator.of(context).pushReplacement(
                              MaterialPageRoute(
                                builder: (_) =>
                                    const NotificationPreferencesScreen(),
                              ),
                            );
                          }
                        : null,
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