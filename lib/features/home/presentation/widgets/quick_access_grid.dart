import 'package:flutter/material.dart';
import '../../../quran/presentation/pages/quran_screen.dart';

class QuickAccessGrid extends StatelessWidget {
  const QuickAccessGrid({super.key});

  @override
  Widget build(BuildContext context) {
    final quickAccessItems = [
      _QuickAccessItem(
        icon: Icons.menu_book,
        label: 'Quran',
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const QuranScreen()),
          );
        },
      ),
      _QuickAccessItem(
        icon: Icons.explore,
        label: 'Qibla',
        onTap: () {
          // TODO: Navigate to Qibla screen
        },
      ),
      _QuickAccessItem(
        icon: Icons.calendar_today,
        label: 'Calendar',
        onTap: () {
          // TODO: Navigate to Calendar screen
        },
      ),
      _QuickAccessItem(
        icon: Icons.favorite,
        label: 'Duas',
        onTap: () {
          // TODO: Navigate to Duas screen
        },
      ),
      _QuickAccessItem(
        icon: Icons.radio_button_checked,
        label: 'Tasbeeh',
        onTap: () {
          // TODO: Navigate to Tasbeeh screen
        },
      ),
      _QuickAccessItem(
        icon: Icons.star,
        label: '99 Names',
        onTap: () {
          // TODO: Navigate to 99 Names screen
        },
      ),
      _QuickAccessItem(
        icon: Icons.mosque,
        label: 'Jummah',
        onTap: () {
          // TODO: Navigate to Jummah screen
        },
      ),
      _QuickAccessItem(
        icon: Icons.format_quote,
        label: 'Azkar',
        onTap: () {
          // TODO: Navigate to Azkar screen
        },
      ),
      _QuickAccessItem(
        icon: Icons.book,
        label: 'Kalmas',
        onTap: () {
          // TODO: Navigate to Kalmas screen
        },
      ),
      _QuickAccessItem(
        icon: Icons.volunteer_activism,
        label: 'Donate',
        onTap: () {
          // TODO: Navigate to Donate screen
        },
      ),
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
      ),
      itemCount: quickAccessItems.length,
      itemBuilder: (context, index) => quickAccessItems[index],
    );
  }
}

class _QuickAccessItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _QuickAccessItem({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              icon,
              color: Theme.of(context).colorScheme.primary,
              size: 24,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  fontWeight: FontWeight.w500,
                ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}