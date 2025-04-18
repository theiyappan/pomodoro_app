import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/pomodoro_stats.dart';
import '../utils/constants.dart';

class PreferencesService {
  static final PreferencesService _instance = PreferencesService._internal();
  late SharedPreferences _prefs;
  bool _initialized = false;

  // Singleton pattern
  factory PreferencesService() {
    return _instance;
  }

  PreferencesService._internal();

  Future<void> init() async {
    if (!_initialized) {
      _prefs = await SharedPreferences.getInstance();
      _initialized = true;
    }
  }

  // Timer settings
  Future<void> saveFocusDuration(int minutes) async {
    await _prefs.setInt(AppConstants.prefKeyFocusDuration, minutes);
  }

  Future<void> saveBreakDuration(int minutes) async {
    await _prefs.setInt(AppConstants.prefKeyBreakDuration, minutes);
  }

  Future<void> saveLongBreakDuration(int minutes) async {
    await _prefs.setInt(AppConstants.prefKeyLongBreakDuration, minutes);
  }

  int getFocusDuration() {
    return _prefs.getInt(AppConstants.prefKeyFocusDuration) ??
        AppConstants.defaultFocusDuration;
  }

  int getBreakDuration() {
    return _prefs.getInt(AppConstants.prefKeyBreakDuration) ??
        AppConstants.defaultBreakDuration;
  }

  int getLongBreakDuration() {
    return _prefs.getInt(AppConstants.prefKeyLongBreakDuration) ??
        AppConstants.defaultLongBreakDuration;
  }

  // Theme settings
  Future<void> saveIsDarkMode(bool isDarkMode) async {
    await _prefs.setBool(AppConstants.prefKeyDarkMode, isDarkMode);
  }

  bool getIsDarkMode() {
    return _prefs.getBool(AppConstants.prefKeyDarkMode) ?? false;
  }

  // App settings
  Future<void> saveEnableLongBreak(bool enable) async {
    await _prefs.setBool(AppConstants.prefKeyEnableLongBreak, enable);
  }

  bool getEnableLongBreak() {
    return _prefs.getBool(AppConstants.prefKeyEnableLongBreak) ?? true;
  }

  Future<void> saveAutoStartBreaks(bool enable) async {
    await _prefs.setBool(AppConstants.prefKeyAutoStartBreaks, enable);
  }

  bool getAutoStartBreaks() {
    return _prefs.getBool(AppConstants.prefKeyAutoStartBreaks) ?? false;
  }

  Future<void> saveAutoStartFocus(bool enable) async {
    await _prefs.setBool(AppConstants.prefKeyAutoStartFocus, enable);
  }

  bool getAutoStartFocus() {
    return _prefs.getBool(AppConstants.prefKeyAutoStartFocus) ?? false;
  }

  Future<void> saveEnableSound(bool enable) async {
    await _prefs.setBool(AppConstants.prefKeyEnableSound, enable);
  }

  bool getEnableSound() {
    return _prefs.getBool(AppConstants.prefKeyEnableSound) ?? true;
  }

  Future<void> saveEnableVibration(bool enable) async {
    await _prefs.setBool(AppConstants.prefKeyEnableVibration, enable);
  }

  bool getEnableVibration() {
    return _prefs.getBool(AppConstants.prefKeyEnableVibration) ?? true;
  }

  // Stats
  Future<void> saveStats(PomodoroStats stats) async {
    final statsJson = jsonEncode(stats.toJson());
    await _prefs.setString('pomodoro_stats', statsJson);
  }

  PomodoroStats getStats() {
    final statsJson = _prefs.getString('pomodoro_stats');
    if (statsJson == null) {
      return PomodoroStats();
    }

    try {
      return PomodoroStats.fromJson(jsonDecode(statsJson));
    } catch (e) {
      print('Error parsing stats: $e');
      return PomodoroStats();
    }
  }
}