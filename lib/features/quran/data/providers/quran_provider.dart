import 'package:flutter/material.dart';
import '../models/quran_models.dart';
import '../services/quran_service.dart';

class QuranProvider extends ChangeNotifier {
  final QuranService _quranService;
  
  List<Surah> _surahs = [];
  bool _isLoading = false;
  String? _error;

  QuranProvider(this._quranService) {
    loadSurahs();
  }

  List<Surah> get surahs => _surahs;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> loadSurahs() async {
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      _surahs = await _quranService.getAllSurahs();
      
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<List<Ayah>> getAyahsForSurah(int surahNumber) async {
    try {
      return await _quranService.getAyahsForSurah(surahNumber);
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return [];
    }
  }

  Future<List<Translation>> getTranslation(int surahNumber, String language) async {
    try {
      return await _quranService.getTranslation(surahNumber, language);
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return [];
    }
  }
}