import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';
import '../providers/quran_provider.dart';
import '../../data/models/quran_models.dart';

class SurahDetailScreen extends StatefulWidget {
  final int surahNumber;
  final int? initialAyah;

  const SurahDetailScreen({
    super.key,
    required this.surahNumber,
    this.initialAyah,
  });

  @override
  State<SurahDetailScreen> createState() => _SurahDetailScreenState();
}

class _SurahDetailScreenState extends State<SurahDetailScreen> {
  late ScrollController _scrollController;
  late final QuranProvider _quranProvider;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
    _quranProvider = context.read<QuranProvider>();
    // Load in the next frame to avoid build phase issues
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadSurah();
    });
  }

  Future<void> _loadSurah() async {
    await _quranProvider.loadSurah(widget.surahNumber);
    if (widget.initialAyah != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _scrollToAyah(widget.initialAyah!);
      });
    }
  }

  void _scrollToAyah(int ayahNumber) {
    if (_scrollController.hasClients) {
      final double itemHeight = 120.0; // Approximate height of each ayah widget
      _scrollController.animateTo(
        (ayahNumber - 1) * itemHeight,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final surah = _quranProvider.surahs[widget.surahNumber - 1];
    return Scaffold(
      appBar: AppBar(
        title: Hero(
          tag: 'surah-${widget.surahNumber}',
          child: Text(surah.englishName),
        ),
        actions: [
          Consumer<QuranProvider>(
            builder: (context, provider, _) {
              return IconButton(
                icon: Icon(
                  provider.isPlaying
                      ? Icons.pause_circle_outline
                      : Icons.play_circle_outline,
                ),
                onPressed: () {
                  if (provider.isPlaying) {
                    provider.stopAudio();
                  } else if (provider.currentSurahAyahs.isNotEmpty) {
                    provider.playAudio(
                      widget.surahNumber,
                      provider.currentSurahAyahs.first.numberInSurah,
                    );
                  }
                },
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.translate),
            onPressed: () {
              // TODO: Show translation selection dialog
            },
          ),
          Consumer<QuranProvider>(
            builder: (context, provider, _) {
              final isBookmarked = provider.bookmarks
                  .contains('${widget.surahNumber}:${provider.lastReadAyah}');
              return IconButton(
                icon: Icon(isBookmarked ? Icons.bookmark : Icons.bookmark_border),
                onPressed: () {
                  provider.toggleBookmark(widget.surahNumber, provider.lastReadAyah);
                },
              );
            },
          ),
        ],
      ),
      body: Consumer<QuranProvider>(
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
                    onPressed: _loadSurah,
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          }

          return Stack(
            children: [
              GestureDetector(
                onHorizontalDragEnd: (details) {
                  if (details.primaryVelocity! > 0 && widget.surahNumber > 1) {
                    // Navigate to previous surah
                    Navigator.pushReplacement(
                      context,
                      PageRouteBuilder(
                        transitionDuration: const Duration(milliseconds: 300),
                        pageBuilder: (context, animation, secondaryAnimation) =>
                            FadeTransition(
                          opacity: animation,
                          child: SurahDetailScreen(
                            surahNumber: widget.surahNumber - 1,
                          ),
                        ),
                      ),
                    );
                  } else if (details.primaryVelocity! < 0 &&
                      widget.surahNumber < provider.surahs.length) {
                    // Navigate to next surah
                    Navigator.pushReplacement(
                      context,
                      PageRouteBuilder(
                        transitionDuration: const Duration(milliseconds: 300),
                        pageBuilder: (context, animation, secondaryAnimation) =>
                            FadeTransition(
                          opacity: animation,
                          child: SurahDetailScreen(
                            surahNumber: widget.surahNumber + 1,
                          ),
                        ),
                      ),
                    );
                  }
                },
                child: ListView.builder(
                  controller: _scrollController,
                  padding: const EdgeInsets.all(16),
                  itemCount: provider.currentSurahAyahs.length,
                  itemBuilder: (context, index) {
                    final ayah = provider.currentSurahAyahs[index];
                    return _AyahCard(
                      ayah: ayah,
                      translation: provider.currentTranslations[ayah.number.toString()],
                      onTap: () {
                        showModalBottomSheet(
                          context: context,
                          builder: (context) => Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              ListTile(
                                leading: const Icon(Icons.share),
                                title: const Text('Share Ayah'),
                                onTap: () {
                                  Navigator.pop(context);
                                  final surah = provider.surahs[widget.surahNumber - 1];
                                  final translation = provider.currentTranslations[ayah.number.toString()];
                                  final shareText = '''${ayah.text}\n\n${translation ?? ''}\n\n- Surah ${surah.englishName} (${surah.name}), Ayah ${ayah.numberInSurah}''';
                                  Share.share(shareText);
                                },
                              ),
                              ListTile(
                                leading: const Icon(Icons.play_arrow),
                                title: const Text('Play Audio'),
                                onTap: () {
                                  Navigator.pop(context);
                                  provider.playAudio(widget.surahNumber, ayah.numberInSurah);
                                },
                              ),
                              ListTile(
                                leading: Icon(
                                  provider.bookmarks.contains('${widget.surahNumber}:${ayah.numberInSurah}')
                                      ? Icons.bookmark
                                      : Icons.bookmark_border,
                                ),
                                title: const Text('Bookmark'),
                                onTap: () {
                                  Navigator.pop(context);
                                  provider.toggleBookmark(widget.surahNumber, ayah.numberInSurah);
                                },
                              ),
                            ],
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
              // Navigation hints
              if (widget.surahNumber > 1)
                Positioned(
                  left: 0,
                  top: 0,
                  bottom: 0,
                  child: Center(
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
                        borderRadius: const BorderRadius.horizontal(right: Radius.circular(12)),
                      ),
                      child: Icon(
                        Icons.chevron_left,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                    ),
                  ),
                ),
              if (widget.surahNumber < provider.surahs.length)
                Positioned(
                  right: 0,
                  top: 0,
                  bottom: 0,
                  child: Center(
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
                        borderRadius: const BorderRadius.horizontal(left: Radius.circular(12)),
                      ),
                      child: Icon(
                        Icons.chevron_right,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                    ),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}

class _AyahCard extends StatelessWidget {
  final Ayah ayah;
  final String? translation;
  final VoidCallback onTap;

  const _AyahCard({
    required this.ayah,
    this.translation,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Container(
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Center(
                      child: Text(
                        ayah.numberInSurah.toString(),
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.primary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  const Spacer(),
                  IconButton(
                    icon: Icon(
                      Icons.play_arrow,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                    onPressed: () {
                      final provider = context.read<QuranProvider>();
                      provider.playAudio(
                        ayah.numberInSurah,
                        ayah.number,
                      );
                    },
                  ),
                  Text(
                    'Juz ${ayah.juz}',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Text(
                ayah.text,
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontFamily: 'Amiri',
                      height: 2.0,
                    ),
                textAlign: TextAlign.right,
              ),
              if (translation != null) ...[
                const SizedBox(height: 16),
                Text(
                  translation!,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}