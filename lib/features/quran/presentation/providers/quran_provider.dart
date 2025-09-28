import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../data/models/quran_models.dart';
import '../../data/services/quran_service.dart';
import 'package:just_audio/just_audio.dart';

class QuranProvider extends ChangeNotifier {
  final QuranService _quranService;
  final SharedPreferences _prefs;
  final AudioPlayer _audioPlayer;

  List<Surah> _surahs = [];
  List<Ayah> _currentSurahAyahs = [];
  Map<String, String> _currentTranslations = {};
  Set<String> _bookmarks = {};
  bool _isLoading = false;
  String? _error;
  int _lastReadSurah = 1;
  int _lastReadAyah = 1;
  bool _isPlaying = false;
  bool _isInitialized = false;

  QuranProvider({
    required QuranService quranService,
    required SharedPreferences prefs,
  })  : _quranService = quranService,
        _prefs = prefs,
        _audioPlayer = AudioPlayer();

  Future<void> initialize() async {
    if (_isInitialized) return;
    try {
      await _initQuran();
      _isInitialized = true;
      notifyListeners();
    } catch (e) {
      _error = 'Failed to initialize Quran: $e';
      _isInitialized = false;
      notifyListeners();
    }
  }

  List<Surah> get surahs => _surahs;
  List<Ayah> get currentSurahAyahs => _currentSurahAyahs;
  Map<String, String> get currentTranslations => _currentTranslations;
  Set<String> get bookmarks => _bookmarks;
  bool get isLoading => _isLoading;
  String? get error => _error;
  int get lastReadSurah => _lastReadSurah;
  int get lastReadAyah => _lastReadAyah;
  bool get isPlaying => _isPlaying;
  bool get isInitialized => _isInitialized;

  Future<void> _initQuran() async {
    try {
      await loadSurahs();
      _isInitialized = true;
      notifyListeners();
    } catch (e) {
      _error = 'Failed to initialize Quran: $e';
      _isInitialized = false;
      notifyListeners();
    }
  }

  Future<void> loadSurahs() async {
    if (_isLoading) return;
    
    try {
      _setLoading(true);
      _surahs = await _quranService.getSurahs();
      _loadBookmarks();
      _loadLastRead();
      _setLoading(false);
    } catch (e) {
      _setError('Failed to load surahs: $e');
    }
  }

  Future<void> loadSurah(int surahNumber) async {
    if (_isLoading) return;
    
    try {
      _setLoading(true);
      final futures = await Future.wait([
        _quranService.getSurahAyahs(surahNumber),
        _quranService.getSurahTranslation(surahNumber),
      ]);
      
      _currentSurahAyahs = futures[0] as List<Ayah>;
      _currentTranslations = futures[1] as Map<String, String>;
      
      _setLoading(false);
    } catch (e) {
      _setError('Failed to load surah details: $e');
    }
  }

  void _setLoading(bool loading) {
    _isLoading = loading;
    _error = null;
    notifyListeners();
  }

  void _setError(String error) {
    _isLoading = false;
    _error = error;
    notifyListeners();
  }

  void _loadBookmarks() {
    final bookmarks = _prefs.getStringList('quran_bookmarks') ?? [];
    _bookmarks = bookmarks.toSet();
    notifyListeners();
  }

  void _loadLastRead() {
    _lastReadSurah = _prefs.getInt('last_read_surah') ?? 1;
    _lastReadAyah = _prefs.getInt('last_read_ayah') ?? 1;
    notifyListeners();
  }

  Future<void> toggleBookmark(int surahNumber, int ayahNumber) async {
    final bookmark = '$surahNumber:$ayahNumber';
    if (_bookmarks.contains(bookmark)) {
      _bookmarks.remove(bookmark);
    } else {
      _bookmarks.add(bookmark);
    }
    await _prefs.setStringList('quran_bookmarks', _bookmarks.toList());
    notifyListeners();
  }

  Future<void> updateLastRead(int surah, int ayah) async {
    _lastReadSurah = surah;
    _lastReadAyah = ayah;
    await _prefs.setInt('last_read_surah', surah);
    await _prefs.setInt('last_read_ayah', ayah);
    notifyListeners();
  }

  Future<void> playAudio(int surahNumber, int ayahNumber) async {
    try {
      _setLoading(true);
      
      // Stop any currently playing audio
      if (_isPlaying) {
        await _audioPlayer.stop();
      }
      
      // Get the audio URL
      String audioUrl = await _quranService.getAudioUrl(surahNumber);
      
      // Configure audio session for background playback
      await _audioPlayer.setAudioSource(
        AudioSource.uri(Uri.parse(audioUrl)),
        preload: true, // Pre-load the audio
      );
      
      // Start playback
      await _audioPlayer.play();
      _isPlaying = true;
      _setLoading(false);
    } catch (e) {
      _setError('Failed to play audio: $e');
      _isPlaying = false;
      await _audioPlayer.stop();
    }
  }

  Future<void> pauseAudio() async {
    await _audioPlayer.pause();
    _isPlaying = false;
    notifyListeners();
  }

  Future<void> stopAudio() async {
    await _audioPlayer.stop();
    _isPlaying = false;
    notifyListeners();
  }

  @override
  void dispose() {
    _audioPlayer.dispose();
    super.dispose();
  }
}