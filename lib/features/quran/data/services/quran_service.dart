import 'package:dio/dio.dart';
import '../models/quran_models.dart';

class QuranService {
  final Dio _dio;
  final String baseUrl = 'https://api.alquran.cloud/v1';

  QuranService() : _dio = Dio();

  Future<List<Surah>> getSurahs() async {
    try {
      final response = await _dio.get('$baseUrl/surah');
      
      if (response.statusCode == 200) {
        final List<dynamic> data = response.data['data'];
        return data.map((surah) => Surah.fromJson(surah)).toList();
      }
      throw Exception('Failed to load surahs');
    } catch (e) {
      throw Exception('Error fetching surahs: $e');
    }
  }

  Future<List<Ayah>> getSurahAyahs(int surahNumber) async {
    try {
      final response = await _dio.get('$baseUrl/surah/$surahNumber');
      
      if (response.statusCode == 200) {
        final List<dynamic> data = response.data['data']['ayahs'];
        return data.map((ayah) => Ayah.fromJson(ayah)).toList();
      }
      throw Exception('Failed to load ayahs');
    } catch (e) {
      throw Exception('Error fetching ayahs: $e');
    }
  }

  Future<Map<String, String>> getSurahTranslation(int surahNumber) async {
    try {
      // Get English translation from Sahih International
      final response = await _dio.get(
        '$baseUrl/surah/$surahNumber/en.sahih'
      );
      
      if (response.statusCode == 200) {
        final List<dynamic> ayahs = response.data['data']['ayahs'];
        final Map<String, String> translations = {};
        
        for (var ayah in ayahs) {
          translations[ayah['numberInSurah'].toString()] = ayah['text'];
        }
        
        return translations;
      }
      throw Exception('Failed to load translation');
    } catch (e) {
      throw Exception('Error fetching translation: $e');
    }
  }

  Future<String> getAudioUrl(int surahNumber) async {
    try {
      // Format surah number with leading zeros
      final formattedNumber = surahNumber.toString().padLeft(3, '0');
      
      // Using a direct CDN URL from Alafasy's recitation
      final audioUrl = 'https://verse.mp3quran.net/arabic/mishary_alafasy/64/$formattedNumber.mp3';
      
      // Verify if the URL is accessible
      final response = await _dio.get(audioUrl);
      if (response.statusCode == 200) {
        return audioUrl;
      }
      
      // If first URL fails, try alternative source
      final backupUrl = 'https://server8.mp3quran.net/afs/$formattedNumber.mp3';
      return backupUrl;
    } catch (e) {
      // If both sources fail, try another backup source
      final formattedNumber = surahNumber.toString().padLeft(3, '0');
      return 'https://server7.mp3quran.net/shur/$formattedNumber.mp3';
    }
  }
}