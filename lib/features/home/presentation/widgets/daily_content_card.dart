import 'package:flutter/material.dart';

class DailyContentCard extends StatelessWidget {
  const DailyContentCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _ContentCard(
          title: 'Ayah of the Day',
          content:
              '"Indeed, Allah is with those who fear Him and those who are doers of good."',
          subtitle: 'Surah An-Nahl, Verse 128',
          icon: Icons.menu_book,
        ),
        const SizedBox(height: 16),
        _ContentCard(
          title: 'Hadith of the Day',
          content:
              'The Prophet (ﷺ) said, "The best among you is the one who learns the Quran and teaches it."',
          subtitle: 'Sahih al-Bukhari 5027',
          icon: Icons.format_quote,
        ),
        const SizedBox(height: 16),
        _ContentCard(
          title: 'Dua Suggestion',
          content:
              'رَبَّنَا آتِنَا فِي الدُّنْيَا حَسَنَةً وَفِي الْآخِرَةِ حَسَنَةً وَقِنَا عَذَابَ النَّارِ',
          subtitle: 'Our Lord, grant us good in this world and good in the Hereafter',
          icon: Icons.favorite,
        ),
      ],
    );
  }
}

class _ContentCard extends StatelessWidget {
  final String title;
  final String content;
  final String subtitle;
  final IconData icon;

  const _ContentCard({
    required this.title,
    required this.content,
    required this.subtitle,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  icon,
                  color: Theme.of(context).colorScheme.primary,
                ),
                const SizedBox(width: 8),
                Text(
                  title,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              content,
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    height: 1.5,
                  ),
            ),
            const SizedBox(height: 8),
            Text(
              subtitle,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Theme.of(context).textTheme.bodySmall?.color,
                  ),
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton.icon(
                  onPressed: () {
                    // TODO: Implement share functionality
                  },
                  icon: const Icon(Icons.share),
                  label: const Text('Share'),
                ),
                const SizedBox(width: 8),
                TextButton.icon(
                  onPressed: () {
                    // TODO: Implement copy functionality
                  },
                  icon: const Icon(Icons.copy),
                  label: const Text('Copy'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}