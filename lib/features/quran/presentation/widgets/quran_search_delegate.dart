import 'package:flutter/material.dart';
import '../providers/quran_provider.dart';
import '../pages/surah_detail_screen.dart';

class QuranSearchDelegate extends SearchDelegate<void> {
  final QuranProvider provider;

  QuranSearchDelegate({required this.provider})
      : super(
          searchFieldLabel: 'Search Surahs',
          keyboardType: TextInputType.text,
        );

  @override
  List<Widget> buildActions(BuildContext context) {
    return [
      if (query.isNotEmpty)
        IconButton(
          icon: const Icon(Icons.clear),
          onPressed: () {
            query = '';
            showSuggestions(context);
          },
        ),
    ];
  }

  @override
  Widget buildLeading(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.arrow_back),
      onPressed: () => close(context, null),
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    return _buildSearchResults(context);
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    return _buildSearchResults(context);
  }

  Widget _buildSearchResults(BuildContext context) {
    if (query.isEmpty) {
      return const Center(
        child: Text('Type to search for a Surah'),
      );
    }

    final searchQuery = query.toLowerCase();
    final results = provider.surahs.where((surah) {
      return surah.englishName.toLowerCase().contains(searchQuery) ||
          surah.englishNameTranslation.toLowerCase().contains(searchQuery);
    }).toList();

    if (results.isEmpty) {
      return const Center(
        child: Text('No results found'),
      );
    }

    return ListView.builder(
      itemCount: results.length,
      itemBuilder: (context, index) {
        final surah = results[index];
        return ListTile(
          leading: Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Center(
              child: Text(
                surah.number.toString(),
                style: TextStyle(
                  color: Theme.of(context).colorScheme.primary,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          title: Text(surah.englishName),
          subtitle: Text(
            '${surah.englishNameTranslation} • ${surah.numberOfAyahs} Verses',
          ),
          trailing: Text(
            surah.name,
            style: TextStyle(
              fontFamily: 'Amiri',
              color: Theme.of(context).colorScheme.primary,
              fontSize: 20,
            ),
          ),
          onTap: () {
            close(context, null);
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => SurahDetailScreen(
                  surahNumber: surah.number,
                ),
              ),
            );
          },
        );
      },
    );
  }
}