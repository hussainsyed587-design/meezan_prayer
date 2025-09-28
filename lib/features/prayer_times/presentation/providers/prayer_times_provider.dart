import 'dart:async';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../data/models/prayer_time.dart';
import '../../data/services/prayer_times_service.dart';

class PrayerTimesProvider extends ChangeNotifier {
  final PrayerTimesService _prayerTimesService;
  final SharedPreferences _prefs;
  List<PrayerTime> _prayerTimes = [];
  bool _isLoading = false;
  String? _error;
  Timer? _updateTimer;

  PrayerTimesProvider({
    required PrayerTimesService prayerTimesService,
    required SharedPreferences prefs,
  })  : _prayerTimesService = prayerTimesService,
        _prefs = prefs {
    _initPrayerTimes();
  }

  List<PrayerTime> get prayerTimes => _prayerTimes;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> _initPrayerTimes() async {
    await _fetchPrayerTimes();
    _startUpdateTimer();
  }

  void _startUpdateTimer() {
    _updateTimer?.cancel();
    _updateTimer = Timer.periodic(const Duration(minutes: 1), (timer) {
      _fetchPrayerTimes();
    });
  }

  Future<void> _fetchPrayerTimes() async {
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      final madhab = _prefs.getString('madhab') ?? 'hanafi';
      final Position position = await Geolocator.getCurrentPosition();
      
      // Map madhab to calculation method
      // 1: Egyptian General Authority of Survey
      // 2: Islamic Society of North America
      // 3: Muslim World League
      // 4: Umm Al-Qura University, Makkah
      // 5: Egyptian General Authority of Survey
      final methodMap = {
        'hanafi': '1',    // Using Egyptian General Authority
        'shafi': '3',     // Using Muslim World League
        'maliki': '3',    // Using Muslim World League
        'hanbali': '4',   // Using Umm Al-Qura University
      };

      _prayerTimes = await _prayerTimesService.getPrayerTimes(
        latitude: position.latitude,
        longitude: position.longitude,
        method: methodMap[madhab] ?? '3', // Default to Muslim World League if madhab not found
      );

      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _isLoading = false;
      _error = e.toString();
      notifyListeners();
    }
  }

  @override
  void dispose() {
    _updateTimer?.cancel();
    super.dispose();
  }
}